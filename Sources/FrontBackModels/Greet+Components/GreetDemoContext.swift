import Foundation

/// Everything the availability rules need, in one value derived once.
///
/// A struct rather than a pile of parameters, because the rules below read it
/// repeatedly and because deriving it once per request is what keeps the
/// server's answer and the client's drawing describing the same instant.
public struct GreetDemoContext: Equatable, Sendable {

    public let phase: GreetDemoPhase
    public let call: GreetDemoCallState

    /// Whether the counterpart has already opened the greet screen. Viewing is
    /// a one-time fact, so offering it twice offers a second first time.
    public let counterpartHasViewed: Bool

    /// The times each side has agreed to, in minutes. `0` is "now".
    public let viewerAgreedMinutes: Set<Int>
    public let counterpartAgreedMinutes: Set<Int>

    /// The times the counterpart has already rejected, so a rejection is not
    /// offered twice for the same proposal.
    public let counterpartRejectedMinutes: Set<Int>

    public init(
        phase: GreetDemoPhase,
        call: GreetDemoCallState,
        counterpartHasViewed: Bool,
        viewerAgreedMinutes: Set<Int>,
        counterpartAgreedMinutes: Set<Int>,
        counterpartRejectedMinutes: Set<Int>
    ) {
        self.phase = phase
        self.call = call
        self.counterpartHasViewed = counterpartHasViewed
        self.viewerAgreedMinutes = viewerAgreedMinutes
        self.counterpartAgreedMinutes = counterpartAgreedMinutes
        self.counterpartRejectedMinutes = counterpartRejectedMinutes
    }

    /// Reads a greet's ledger into the facts the rules need.
    ///
    /// - Parameters:
    ///   - events: every event on the greet. Sorted here rather than assumed
    ///     sorted, because the call state depends on which CallKit action is
    ///     LAST and a caller that passes them in arrival order would otherwise
    ///     get a different answer from one that passes them in sequence order.
    ///   - viewerID: the member looking at the screen, or calling the endpoint.
    ///   - counterpartID: the other member on the greet.
    ///   - hasEnded: whether the greeting itself carries an end date. Passed in
    ///     rather than inferred, because the server knows it directly and an
    ///     ending action can be missing from a client's partial ledger.
    public static func derive(
        events: [GreetEvent],
        viewerID: UUID,
        counterpartID: UUID,
        hasEnded: Bool
    ) -> GreetDemoContext {
        let ordered: [GreetEvent] = events.sorted { $0.serverSequenceNumber < $1.serverSequenceNumber }

        let viewerAgreed: Set<Int> = Set(
            ordered.filter { $0.actorUserID == viewerID }.compactMap { $0.action.agreeToTime }
        )
        let counterpartAgreed: Set<Int> = Set(
            ordered.filter { $0.actorUserID == counterpartID }.compactMap { $0.action.agreeToTime }
        )
        let counterpartRejected: Set<Int> = Set(
            ordered
                .filter { $0.actorUserID == counterpartID }
                .compactMap { event -> Int? in
                    if case .rejectTime(let minutes) = event.action { return minutes }
                    return nil
                }
        )

        let viewed: Bool = ordered.contains {
            $0.actorUserID == counterpartID && $0.action.isViewedGreetScreen
        }

        // The LAST CallKit action decides the call state. A greet can carry more
        // than one call, and counting or searching for "any callInitiated" would
        // report a call in progress forever after the first one ended.
        let call = callState(ordered: ordered, viewerID: viewerID)

        let endedByAction: Bool = ordered.contains { event in
            switch event.action {
            case .dismissGreet, .closeApp, .tappedRedVoipReject, .confirmedMet, .rated:
                return true
            default:
                return false
            }
        }

        let phase = phase(
            hasEnded: hasEnded || endedByAction,
            viewerAgreed: viewerAgreed,
            counterpartAgreed: counterpartAgreed
        )

        return GreetDemoContext(
            phase: phase,
            call: call,
            counterpartHasViewed: viewed,
            viewerAgreedMinutes: viewerAgreed,
            counterpartAgreedMinutes: counterpartAgreed,
            counterpartRejectedMinutes: counterpartRejected
        )
    }

    private static func callState(ordered: [GreetEvent], viewerID: UUID) -> GreetDemoCallState {
        guard let lastCall = ordered.last(where: { $0.action.isCallKitAction }) else { return .none }
        switch lastCall.action {
        case .callInitiated:
            return lastCall.actorUserID == viewerID ? .ringingFromViewer : .ringingFromCounterpart
        case .callAnswered:
            return .connected
        case .callDeclined, .callEnded:
            return .none
        default:
            return .none
        }
    }

    private static func phase(
        hasEnded: Bool,
        viewerAgreed: Set<Int>,
        counterpartAgreed: Set<Int>
    ) -> GreetDemoPhase {
        if hasEnded { return .ended }
        let shared: Set<Int> = viewerAgreed.intersection(counterpartAgreed)
        if !shared.isEmpty { return .bothAgreed }
        if !viewerAgreed.isEmpty { return .viewerProposed }
        if !counterpartAgreed.isEmpty { return .counterpartProposed }
        return .awaitingAgreement
    }
}
