import Foundation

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
            return agreedToMeet(minutes: minutes, in: context, counterpartName: counterpartName)

        case .rejectTime(let minutes):
            return rejectTime(minutes: minutes, in: context, counterpartName: counterpartName)

        case .callInitiated, .callAnswered, .callDeclined:
            return callAvailability(of: action, in: context, counterpartName: counterpartName)

        case .callEnded, .tappedRedVoipReject:
            return callEndingAvailability(of: action, in: context)

        case .notGettingCloser, .confirmedMet:
            return agreedPhaseAvailability(of: action, in: context, counterpartName: counterpartName)

        case .viewedGreetScreen:
            return viewedAvailability(in: context, counterpartName: counterpartName)

        case .dismissGreet, .closeApp:
            // closeApp: available while there is something to walk away from, which the
            // `.ended` guard above has already established.
            // dismissGreet: reached only while the greet is still live; the early return
            // above covers the ended case so the demo partner can always clear leftover UI.
            return .available

        case .manualGreetInitiated, .travelTimeToVenue, .travelDistanceToVenue, .rated:
            return .unavailable(reason: "This is not one of the actions a demo can drive.")
        }
    }

    private static func agreedToMeet(
        minutes: Int,
        in context: GreetDemoContext,
        counterpartName: String
    ) -> GreetDemoAvailability {
        guard !context.counterpartAgreedMinutes.contains(minutes) else {
            return .unavailable(
                reason: "\(counterpartName) has already agreed to \(Self.readable(minutes))."
            )
        }
        return .available
    }

    private static func rejectTime(
        minutes: Int,
        in context: GreetDemoContext,
        counterpartName: String
    ) -> GreetDemoAvailability {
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
    }

    private static func callAvailability(
        of action: GreetAction,
        in context: GreetDemoContext,
        counterpartName: String
    ) -> GreetDemoAvailability {
        switch action {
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

        default:
            return .unavailable(reason: "This is not one of the actions a demo can drive.")
        }
    }

    private static func callEndingAvailability(
        of action: GreetAction,
        in context: GreetDemoContext
    ) -> GreetDemoAvailability {
        switch action {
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
        default:
            return .unavailable(reason: "This is not one of the actions a demo can drive.")
        }
    }

    private static func agreedPhaseAvailability(
        of action: GreetAction,
        in context: GreetDemoContext,
        counterpartName: String
    ) -> GreetDemoAvailability {
        guard context.phase == .bothAgreed else {
            if case .confirmedMet = action {
                return .unavailable(
                    reason: "A meeting cannot be confirmed before you have both agreed to one."
                )
            }
            return .unavailable(
                reason: "Nobody is travelling yet. You and \(counterpartName) have to agree on a time first."
            )
        }
        return .available
    }

    private static func viewedAvailability(
        in context: GreetDemoContext,
        counterpartName: String
    ) -> GreetDemoAvailability {
        guard !context.counterpartHasViewed else {
            return .unavailable(reason: "\(counterpartName) has already opened this greet.")
        }
        return .available
    }

    /// "now" and "in 30 minutes" rather than "0" and "30", because the sentences
    /// above are read by a person.
    static func readable(_ minutes: Int) -> String {
        minutes == 0 ? "meeting now" : "meeting in \(minutes) minutes"
    }
}
