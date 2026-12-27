import Foundation

/// Whether the card may be shown for this venue right now.
public enum VenuePitchEligibility: Equatable, Sendable {

    case eligible

    /// Suppressed, with a reason a person can read. Every reason in the policy is
    /// distinct, so a log line identifies which rule fired without a rule id.
    case suppressed(reason: String)

    /// Whether the card may be shown, for callers that only need the answer.
    public var isEligible: Bool {
        switch self {
        case .eligible: return true
        case .suppressed: return false
        }
    }

    /// Which rule stopped it, or nil when nothing did.
    public var suppressionReason: String? {
        switch self {
        case .eligible: return nil
        case .suppressed(let reason): return reason
        }
    }
}
