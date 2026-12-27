public enum GreetDemoRules {

    /// Whether this action describes something that could happen next.
    ///
    /// The counterpart's name is interpolated into the sentences so a reviewer
    /// reads about a person rather than about "the counterpart".
    ///
    /// - Parameters:
    ///   - action: the counterpart action being considered.
    ///   - context: the greet's state, from `GreetDemoContext.derive`.
    ///   - counterpartName: how to refer to the other member.
    public static func availability(
        of action: GreetAction,
        in context: GreetDemoContext,
        counterpartName: String
    ) -> GreetDemoAvailability {

        // Dismiss stays reachable even after the greet has ended. The App Review demo
        // partner needs a way to clear leftover meetup UI at all times; locking every
        // row behind the ended guard left Tom with no dismiss once the greet was over.
        // Other actions still cannot write history onto an ended greet.
        if case .dismissGreet = action {
            return .available
        }

        // One rule above all the others: a greet that is over cannot gain history.
        guard context.phase != .ended else {
            return .unavailable(reason: "This greet has ended, so nothing more can happen on it.")
        }

        switch action {

        case .agreedToMeet(let minutes):
            guard !context.counterpartAgreedMinutes.contains(minutes) else {
                return .unavailable(
                    reason: "\(counterpartName) has already agreed to \(Self.readable(minutes))."
                )
            }
            return .available

        case .rejectTime(let minutes):
            guard context.viewerAgreedMinutes.contains(minutes) else {
                return .unavailable(
                    reason: "There is nothing to reject until you propose \(Self.readable(minutes))."
                )
            }
            guard !context.counterpartRejectedMinutes.contains(minutes) else {
                return .unavailable(
                    reason: "\(counterpartName) has already turned down \(Self.readable(minutes))."
                )
            }
            guard !context.counterpartAgreedMinutes.contains(minutes) else {
                return .unavailable(
                    reason: "\(counterpartName) already agreed to \(Self.readable(minutes))."
                )
            }
            return .available

        case .viewedGreetScreen:
            guard !context.counterpartHasViewed else {
                return .unavailable(reason: "\(counterpartName) has already opened this greet.")
            }
            return .available

        case .callInitiated:
            guard context.call == .none else {
                return .unavailable(reason: "A call is already in progress.")
            }
            return .available

        case .callAnswered:
            guard context.call == .ringingFromViewer else {
                return .unavailable(
                    reason: "\(counterpartName) can only answer a call you have started and that is still ringing."
                )
            }
            return .available

        case .callDeclined:
            guard context.call == .ringingFromViewer else {
                return .unavailable(
                    reason: "\(counterpartName) can only decline a call you have started and that is still ringing."
                )
            }
            return .available

        case .callEnded:
            guard context.call == .connected else {
                return .unavailable(reason: "No call is connected, so there is nothing to hang up.")
            }
            return .available

        case .tappedRedVoipReject:
            guard context.call == .ringingFromViewer || context.call == .ringingFromCounterpart else {
                return .unavailable(reason: "The red button belongs to a ringing call, and nothing is ringing.")
            }
            return .available

        case .notGettingCloser:
            guard context.phase == .bothAgreed else {
                return .unavailable(
                    reason: "Nobody is travelling yet. You and \(counterpartName) have to agree on a time first."
                )
            }
            return .available

        case .confirmedMet:
            guard context.phase == .bothAgreed else {
                return .unavailable(
                    reason: "A meeting cannot be confirmed before you have both agreed to one."
                )
            }
            return .available

        case .dismissGreet:
            // Reached only while the greet is still live; the early return above covers
            // the ended case so the demo partner can always clear leftover UI.
            return .available

        case .closeApp:
            // Walking away via close is available for as long as there is something to
            // walk away from, which the `.ended` guard above has already established.
            return .available

        case .manualGreetInitiated, .travelTimeToVenue, .travelDistanceToVenue, .rated:
            return .unavailable(reason: "This is not one of the actions a demo can drive.")
        }
    }

    /// "now" and "in 30 minutes" rather than "0" and "30", because the sentences
    /// above are read by a person.
    static func readable(_ minutes: Int) -> String {
        minutes == 0 ? "meeting now" : "meeting in \(minutes) minutes"
    }
}
