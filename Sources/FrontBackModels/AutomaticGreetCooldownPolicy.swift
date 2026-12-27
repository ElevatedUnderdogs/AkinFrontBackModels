import Foundation

// MARK: - The rules

/// Every rule about whether the app may introduce two members WITHOUT being asked.
///
/// A namespace of pure functions over `AutomaticGreetContext`: it reads no database, no clock and
/// no environment, which is what lets the server, a client and a test each ask the same question
/// and get the same answer. Every duration below is a first guess and every one of them is tunable
/// on the server without an app release, which `AutomaticGreetTuning` does.
public enum AutomaticGreetCooldownPolicy {

    // MARK: Durations
    //
    // Every one of these is argued in `docs/goal-loop-20-evidence/S-C2-durations.json` in the akin
    // repository, and every one is a first guess about member behaviour that nobody has measured.
    // That is why `defaultPairCooldown` and the two cap values are server tunable (item S-C12) and
    // the four outcome lengths are not: the outcome lengths encode what each outcome MEANS, and a
    // server that could set a decline to cool for less time than a timeout could make the set
    // incoherent from a dashboard.

    /// The cooldown when the last greet's outcome is `unknown`, which includes every greet that is
    /// still open. Twenty four hours, so two compatible members in the same place all day are
    /// introduced exactly once.
    public static let defaultPairCooldown: TimeInterval = 24 * 60 * 60

    /// Either member said no. The clearest nuisance in the set if repeated.
    public static let declinedCooldown: TimeInterval = 30 * 24 * 60 * 60

    /// It timed out with nobody answering. The commonest cause is a phone nobody was looking at,
    /// which is a bad moment rather than a decision.
    public static let expiredUnansweredCooldown: TimeInterval = 3 * 24 * 60 * 60

    /// Somebody opted in and then left. A softer no than a decline and still a withdrawal.
    public static let endedEarlyCooldown: TimeInterval = 7 * 24 * 60 * 60

    /// They met. The longest, because success is the case where an automatic introduction adds the
    /// least: two people who have met have every ordinary means of arranging a second meeting.
    public static let metCooldown: TimeInterval = 90 * 24 * 60 * 60

    /// How many automatic greets one member may receive in the window, from anybody.
    public static let defaultMemberCap: Int = 3

    /// The window the cap is counted over. A cap without a window is not a rule, and the two are
    /// separate constants because the server tunes them separately.
    public static let defaultMemberCapWindow: TimeInterval = 24 * 60 * 60

    /// The rules that are about ONE member, with no second member involved.
    ///
    /// GOAL_LOOP20 item S-C14. A member who is getting no automatic introductions at all is asking
    /// a question about THEMSELVES, not about a particular person, and the answer is usually one of
    /// these seven. Reusing `evaluate` for it would mean inventing a fake second member and then
    /// hoping none of the pair rules fired on the fake.
    ///
    /// The order is the same as `evaluate`'s and for the same reason: consent first, so a member
    /// who has turned Auto greets off is told that rather than told about a cap they never reached.
    public static func memberLevelSuppression(
        for member: AutomaticGreetContext.Member,
        now: Date,
        cap: Int = defaultMemberCap,
        capWindow: TimeInterval = defaultMemberCapWindow,
        oldestGreetInWindowAt: Date? = nil
    ) -> AutomaticGreetSuppression? {
        if !member.automaticGreetsEnabled { return .automaticGreetsOff(isScanner: true) }
        if member.isHiddenFromNearby { return .hiddenFromNearby(isScanner: true) }
        if !member.isEmailVerified { return .unverified(isScanner: true) }
        if let until = member.busyUntil, until > now { return .busy(isScanner: true, until: until) }
        if !member.isWithinStatedAvailability { return .outsideStatedAvailability(isScanner: true) }
        if member.automaticGreetsInWindow >= cap {
            return .memberCapReached(
                isScanner: true,
                count: member.automaticGreetsInWindow,
                cap: cap,
                until: (oldestGreetInWindowAt ?? now).addingTimeInterval(capWindow)
            )
        }
        return nil
    }

    /// The cooldown for an outcome.
    public static func cooldown(
        for outcome: AutomaticGreetOutcome,
        default defaultCooldown: TimeInterval = defaultPairCooldown
    ) -> TimeInterval {
        switch outcome {
        case .declined: return declinedCooldown
        case .expiredUnanswered: return expiredUnansweredCooldown
        case .endedEarly: return endedEarlyCooldown
        case .met: return metCooldown
        case .unknown: return defaultCooldown
        }
    }

    // MARK: The decision

    /// Whether an automatic greet may be created for this pair right now.
    ///
    /// The order of the checks is not arbitrary and is not an optimisation. It runs from the rules
    /// that are about CONSENT, through the ones about STATE, to the one about time, because a
    /// member who has turned Auto greets off should be told that rather than told about a cooldown
    /// they never asked for. A log line that names `pair_cooldown` for a member who is opted out
    /// entirely would send the next reader looking in the wrong place.
    public static func evaluate(_ context: AutomaticGreetContext) -> AutomaticGreetEligibility {

        if let reason = consentSuppression(context) { return .suppressed(reason) }
        if let reason = currentStateSuppression(context) { return .suppressed(reason) }
        if let reason = historySuppression(context) { return .suppressed(reason) }
        if let reason = volumeSuppression(context) { return .suppressed(reason) }
        if let reason = pairTimerSuppression(context) { return .suppressed(reason) }

        // 8. A place to meet, last, because it is the only input a caller may not know yet.
        //
        // The field was on the context and read by nothing, so a caller who passed `false` was
        // told the pair were eligible. The one caller today passes `true` with a comment saying it
        // cannot know: the venue is chosen inside `triggerGreetForMultiple` after a live Places
        // call, and the rule is enforced there with this same reason. Honoured here so the next
        // caller, who may know, is obeyed rather than ignored.
        if !context.hasVenueBetweenThem {
            return .suppressed(.noVenueBetweenThem)
        }

        return .eligible
    }

    static func consentSuppression(_ context: AutomaticGreetContext) -> AutomaticGreetSuppression? {

        // 1. Consent, both ways. The scanner side is new in GOAL_LOOP20: before it, the Auto
        //    greets switch was read only for the candidate, so a member who had opted out could
        //    still trigger a scan that created a greet FOR THEMSELVES, with a settings row and a
        //    push. A switch that filters other people out of your results is a filter; a switch
        //    that decides whether you may be introduced is a consent, and this one is labelled as
        //    the second.
        if !context.scanner.automaticGreetsEnabled {
            return .automaticGreetsOff(isScanner: true)
        }
        if !context.candidate.automaticGreetsEnabled {
            return .automaticGreetsOff(isScanner: false)
        }

        // 2. A block is a standing instruction and outranks everything below it.
        if context.isBlockedEitherWay {
            return .blocked
        }

        if context.scanner.isHiddenFromNearby {
            return .hiddenFromNearby(isScanner: true)
        }
        if context.candidate.isHiddenFromNearby {
            return .hiddenFromNearby(isScanner: false)
        }

        // 3. Account state.
        if !context.scanner.isEmailVerified {
            return .unverified(isScanner: true)
        }
        if !context.candidate.isEmailVerified {
            return .unverified(isScanner: false)
        }
        if context.candidate.hasConfirmedModerationFlag {
            return .moderationFlagged
        }

        return nil
    }

    static func currentStateSuppression(_ context: AutomaticGreetContext) -> AutomaticGreetSuppression? {
        // 4. Right now.
        if context.scannerIsInAGreet {
            return .alreadyInAGreet(isScanner: true)
        }
        if context.candidateIsInAGreet {
            return .alreadyInAGreet(isScanner: false)
        }
        if let until = context.scanner.busyUntil, until > context.now {
            return .busy(isScanner: true, until: until)
        }
        if let until = context.candidate.busyUntil, until > context.now {
            return .busy(isScanner: false, until: until)
        }
        if !context.candidate.isReachable {
            return .unreachable
        }
        if let until = context.candidateFrozenUntil, until > context.now {
            return .frozenByAnotherMember(until: until)
        }
        if !context.scanner.isWithinStatedAvailability {
            return .outsideStatedAvailability(isScanner: true)
        }
        if !context.candidate.isWithinStatedAvailability {
            return .outsideStatedAvailability(isScanner: false)
        }
        return nil
    }

    static func historySuppression(_ context: AutomaticGreetContext) -> AutomaticGreetSuppression? {
        // 5. This pair's history.
        if context.hasPendingUnansweredGreet {
            return .pendingGreetUnanswered
        }
        if context.lastAutomaticGreetOutcome == .met {
            // Checked before the timer so the member facing reason is the true one. "You two have
            // already met" is what a member would recognise; "you were introduced recently" is not
            // what they would say about somebody they had a drink with.
            if let last = context.lastAutomaticGreetAt,
               context.now < last.addingTimeInterval(metCooldown) {
                return .alreadyMet(until: last.addingTimeInterval(metCooldown))
            }
        }

        return nil
    }

    static func volumeSuppression(_ context: AutomaticGreetContext) -> AutomaticGreetSuppression? {
        // 6. Volume, before the pair timer, because a member at their cap should be told about the
        //    cap rather than about one particular person.
        //
        //    BOTH members, as of Phase S-G. It was the scanner only, defended by a comment saying
        //    the cap protects the member being interrupted and the scanner is the one being
        //    interrupted. An automatic greet interrupts both of them, so a member who had taken
        //    their three could still be introduced any number of times by other people walking
        //    past, which is the crowded room this rule is named for. The scanner is checked first
        //    because a member is owed the reason they can act on.
        if context.scanner.automaticGreetsInWindow >= context.cap {
            let clearsAt = (context.scannerOldestGreetInWindowAt ?? context.now)
                .addingTimeInterval(context.capWindow)
            return .memberCapReached(
                isScanner: true,
                count: context.scanner.automaticGreetsInWindow,
                cap: context.cap,
                until: clearsAt
            )
        }
        if context.candidate.automaticGreetsInWindow >= context.cap {
            let clearsAt = (context.candidateOldestGreetInWindowAt ?? context.now)
                .addingTimeInterval(context.capWindow)
            return .memberCapReached(
                isScanner: false,
                count: context.candidate.automaticGreetsInWindow,
                cap: context.cap,
                until: clearsAt
            )
        }

        return nil
    }

    static func pairTimerSuppression(_ context: AutomaticGreetContext) -> AutomaticGreetSuppression? {
        // 7. The pair timer, last.
        //
        //    Item S-C11: a cooldown is a member saying leave me alone for this long, and the other
        //    member's shorter setting must not override it. So the LONGER of the two chosen values
        //    wins, and a member who has chosen nothing follows the server's default.
        //
        //    What a choice replaces is the DEFAULT, and only the default. This read
        //    `chosen ?? cooldown(for:default:)`, which let a choice replace the outcome's own
        //    length too: a member who DECLINED an introduction is owed thirty days by
        //    `declinedCooldown`, and could be introduced to the person they declined one hour
        //    later because the other member had picked one hour. A decline is a refusal and the
        //    control is labelled "How long we wait before introducing you to the same person
        //    again", not "how long a refusal lasts". So the outcome's length is a FLOOR that a
        //    choice may lengthen and may not shorten.
        //
        //    `.met` never reaches this line: step 5 above returns first, with a sentence a member
        //    would recognise.
        if let last = context.lastAutomaticGreetAt {
            let chosen: TimeInterval? = [
                context.scanner.chosenCooldownSeconds,
                context.candidate.chosenCooldownSeconds
            ].compactMap { $0 }.max()
            // `.unknown` is not a floor. It is the case that HAS no outcome specific length, so
            // `cooldown(for:default:)` answers the default for it, and the default is precisely
            // what a member's choice replaces: the control says "The default is 1 day, and Use the
            // default in the list puts you back on it", so a member who picks one hour means one
            // hour. Treating it as a floor would make every choice shorter than the default do
            // nothing, silently.
            let outcomeFloor: TimeInterval = context.lastAutomaticGreetOutcome == .unknown
                ? 0
                : cooldown(for: context.lastAutomaticGreetOutcome, default: context.defaultCooldown)
            let length = max(chosen ?? context.defaultCooldown, outcomeFloor)
            let until = last.addingTimeInterval(length)
            if context.now < until {
                return .pairCooldown(until: until)
            }
        }

        return nil
    }

}
