import Foundation

/// The cooldown rules, as one pure function.
///
/// Aggressive early then decaying, handing off to outcome adaptive freezes, keyed by
/// shift. Pure so the whole rule set is testable without a database and so the same
/// verdict can be computed on the client for an explanation string.
public enum VenueCooldownPolicy {

    // MARK: Freeze lengths

    /// A venue that said no is not asked again for this long.
    public static let declinedFreeze: TimeInterval = 90 * 24 * 60 * 60

    /// The shortest wait a hostile staff behaviour report can leave behind.
    public static let hostileReportFloor: TimeInterval = 10 * 24 * 60 * 60

    /// The longest wait any report can produce, the same ninety days a refusal buys.
    public static let hostileReportCeiling: TimeInterval = 90 * 24 * 60 * 60

    /// The wait after a report that the staff were rude or made somebody feel
    /// unwelcome: at least ten days, otherwise three times what the venue was
    /// already waiting, and never more than ninety days.
    ///
    /// Pure, and separate from ``evaluate(_:)``, so the rule can be read and tested
    /// on its own and computed identically on the client for an explanation string.
    /// Only the escalation is in here. Whether a given report escalates at all is a
    /// question about who filed it and when, which the server answers.
    public static func hostileReportWait(currentWait: TimeInterval) -> TimeInterval {
        let escalated = max(hostileReportFloor, currentWait * 3)
        return min(escalated, hostileReportCeiling)
    }

    /// Interested but not signed up. Short, because the next conversation is the
    /// one that lands.
    public static let receptiveFreeze: TimeInterval = 7 * 24 * 60 * 60

    /// They already knew. No point repeating it soon, but they are not a no.
    public static let alreadyKnewFreeze: TimeInterval = 30 * 24 * 60 * 60

    /// Nobody got a chance to say anything. The venue learned nothing, so the freeze
    /// is short, but it is not zero: the same rush is probably still on.
    public static let noChanceFreeze: TimeInterval = 24 * 60 * 60

    /// The conservative default. Used when the customer skipped, and when the card
    /// was shown and nothing at all was reported.
    public static let conservativeFreeze: TimeInterval = 14 * 24 * 60 * 60

    /// How many introductions a venue nobody has reported on may receive before the
    /// adaptive rules take over. Aggressive early, in the decisions table's words.
    public static let earlyPitchAllowance: Int = 2

    // MARK: Evaluation

    public static func evaluate(_ context: VenuePitchContext) -> VenuePitchEligibility {

        if let verdict = engagedSuppression(context) { return verdict }
        if let verdict = declinedVerdict(context) { return verdict }
        if let verdict = shiftSuppression(context) { return verdict }
        if let verdict = unreportedVerdict(context) { return verdict }
        if let verdict = outcomeAdaptiveVerdict(context) { return verdict }

        return .eligible
    }

    static func engagedSuppression(_ context: VenuePitchContext) -> VenuePitchEligibility? {

        // 1. A participating venue is never introduced to the thing it is running.
        if context.state == .engaged {
            return .suppressed(
                reason: """
                This venue already has Map Mates running, so there is nothing to \
                introduce.
                """
            )
        }
        return nil
    }

    static func declinedVerdict(_ context: VenuePitchContext) -> VenuePitchEligibility? {
        // 2. A refusal is honoured for a long time, and the reason says until when.
        //
        // Timed from the refusal, not from the last pitch.
        //
        // It used to be `lastPitchAt`, and every lookup that produces that value
        // excludes the greet being asked about, because a greet's own two rows
        // must not suppress each other. So a refusal was defeated within minutes
        // by the other person in the same meet, who was handed an eligible verdict
        // and asked to walk up to the same counter; and a venue whose last other
        // introduction happened to be ninety days ago was eligible on the day it
        // said no. An adversarial pass walked both. `lastRefusalAt` is over every
        // introduction the venue has had, this greet included, because a refusal
        // is a fact about the venue rather than about one card.
        if context.state == .declined {
            guard let refusedAt = context.lastRefusalAt ?? context.lastPitchAt else {
                return .suppressed(
                    reason: """
                    This venue is on record as having declined, and no date was \
                    recorded for the refusal, so the freeze cannot be timed out. It \
                    stays suppressed until an outcome is recorded that moves it.
                    """
                )
            }

            let freezeEnds = refusedAt.addingTimeInterval(declinedFreeze)
            if context.now < freezeEnds {
                return .suppressed(
                    reason: """
                    This venue said no on \(Self.dayString(refusedAt)). It is not \
                    asked again until \(Self.dayString(freezeEnds)).
                    """
                )
            }
            return .eligible
        }
        return nil
    }

    static func shiftSuppression(_ context: VenuePitchContext) -> VenuePitchEligibility? {
        // 3. One introduction per shift, always. This is the rule that stops four
        //    customers in one evening from pitching the same bartender four times,
        //    and it fires whether or not anybody reported an outcome.
        if let lastPitchShiftBucket = context.lastPitchShiftBucket,
           lastPitchShiftBucket == context.shiftBucket,
           let lastPitchAt = context.lastPitchAt,
           Self.isSameLocalDayWindow(lastPitchAt, context.now) {
            return .suppressed(
                reason: """
                Somebody has already shown this venue the introduction during the \
                \(context.shiftBucket.rawValue) shift. The next one waits for a \
                different shift.
                """
            )
        }
        return nil
    }

    static func unreportedVerdict(_ context: VenuePitchContext) -> VenuePitchEligibility? {
        // 4. Nothing reported yet: aggressive early, then the conservative freeze.
        guard let lastOutcome = context.lastOutcome else {
            if context.pitchCountInWindow < earlyPitchAllowance {
                return .eligible
            }

            guard let lastPitchAt = context.lastPitchAt else {
                return .suppressed(
                    reason: """
                    This venue has reached the early allowance of \
                    \(earlyPitchAllowance) introductions with nothing reported back, \
                    and no date was recorded for the most recent one, so the freeze \
                    cannot be timed out.
                    """
                )
            }

            let freezeEnds = lastPitchAt.addingTimeInterval(conservativeFreeze)
            if context.now < freezeEnds {
                return .suppressed(
                    reason: """
                    This venue has been shown the introduction \
                    \(context.pitchCountInWindow) times with nothing reported back, \
                    so it waits the conservative \
                    \(Self.dayCount(conservativeFreeze)) days, until \
                    \(Self.dayString(freezeEnds)).
                    """
                )
            }
            return .eligible
        }
        return nil
    }

    static func outcomeAdaptiveVerdict(_ context: VenuePitchContext) -> VenuePitchEligibility? {
        guard let lastOutcome = context.lastOutcome else { return nil }
        // 5. Outcome adaptive.
        let freeze: TimeInterval
        let outcomeSentence: String

        switch lastOutcome {
        case .receptive:
            freeze = receptiveFreeze
            outcomeSentence = "The last person here was interested"
        case .alreadyKnew:
            freeze = alreadyKnewFreeze
            outcomeSentence = "The staff here already knew about Map Mates"
        case .notReceptive:
            freeze = declinedFreeze
            outcomeSentence = "The last person here was not interested"
        case .staffRude:
            freeze = hostileReportWait(currentWait: context.currentWait ?? 0)
            outcomeSentence = "The last person we sent here was made to feel unwelcome"
        case .noChance:
            freeze = noChanceFreeze
            outcomeSentence = "The last customer never got an opening to say anything"
        case .skipped:
            freeze = conservativeFreeze
            outcomeSentence = "The last customer chose not to introduce it"
        case .other:
            freeze = conservativeFreeze
            outcomeSentence = "The last customer described how it went in their own words"
        }

        guard let lastPitchAt = context.lastPitchAt else {
            return .suppressed(
                reason: """
                \(outcomeSentence), and no date was recorded for that introduction, \
                so the \(Self.dayCount(freeze)) day freeze cannot be timed out.
                """
            )
        }

        let freezeEnds = lastPitchAt.addingTimeInterval(freeze)
        if context.now < freezeEnds {
            return .suppressed(
                reason: """
                \(outcomeSentence), on \(Self.dayString(lastPitchAt)). The next \
                introduction here is offered from \(Self.dayString(freezeEnds)).
                """
            )
        }

        return .eligible
        return nil
    }

    // MARK: Helpers

    /// Whether two moments are close enough that they are the same working shift
    /// rather than the same named bucket a week apart.
    ///
    /// Eighteen hours rather than a calendar day, so an overnight shift that starts
    /// before midnight and ends after it is one shift, while the same bucket
    /// tomorrow is a new one.
    static func isSameLocalDayWindow(_ earlier: Date, _ later: Date) -> Bool {
        later.timeIntervalSince(earlier) < 18 * 60 * 60
    }

    static func dayCount(_ interval: TimeInterval) -> Int {
        Int(interval / (24 * 60 * 60))
    }

    /// A date rendered for a human reading a suppression reason. Fixed to a stable
    /// locale and to UTC so the same input produces the same string in a test on any
    /// machine, which is what makes the reasons assertable.
    static func dayString(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(identifier: "UTC")
        formatter.dateFormat = "d MMMM yyyy"
        return formatter.string(from: date)
    }
}
