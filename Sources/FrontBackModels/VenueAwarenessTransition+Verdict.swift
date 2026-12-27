import Foundation

extension VenueAwarenessTransition {
    /// The verdict for one ordered pair.
    public enum Verdict: Equatable, Sendable {
        case allowed
        case rejected(Rejection)

        /// Whether the transition may proceed, for callers that only need the answer.
        public var isAllowed: Bool {
            switch self {
            case .allowed: return true
            case .rejected: return false
            }
        }
    }
}
