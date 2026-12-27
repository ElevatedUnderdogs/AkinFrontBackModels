import Foundation

// MARK: - Whether an automatic greet may be created

/// The whole answer the policy gives: create the greet, or do not and say which rule stopped it.
///
/// Two cases rather than a Bool and an optional reason, because the two states a Bool allows that
/// this does not, eligible WITH a reason and ineligible WITHOUT one, are both nonsense and both
/// representable in the Bool version.
public enum AutomaticGreetEligibility: Equatable, Sendable {

    /// Nothing stops it. The caller creates the greet.
    case eligible

    /// One rule stopped it, and it is the FIRST one `evaluate` reached rather than the only one
    /// that applies: the order is the order a member should be told about, so being blocked is
    /// reported as blocked and not as a cooldown that happens also to be running.
    case suppressed(AutomaticGreetSuppression)

    /// True when the greet may be created. The rule, when there is one, is `suppression`.
    public var isEligible: Bool {
        switch self {
        case .eligible: return true
        case .suppressed: return false
        }
    }

    /// The rule that stopped it, or nil when nothing did.
    public var suppression: AutomaticGreetSuppression? {
        switch self {
        case .eligible: return nil
        case .suppressed(let reason): return reason
        }
    }
}
