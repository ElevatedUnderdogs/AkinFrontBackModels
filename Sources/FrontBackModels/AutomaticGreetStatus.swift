import Foundation

// MARK: - Asking why there was no introduction

/// The gate's verdict for one pair, in a form a client can render and a test can assert on.
///
/// GOAL_LOOP20 items S-C14 and S-C15. A member who knows somebody compatible is nearby and gets no
/// introduction should be able to find out why, in the app, without support. That is only possible
/// if the reason travels as a VALUE: a client handed prose could print it and nothing else.
public struct AutomaticGreetStatus: Codable, Hashable, Equatable, Sendable {

    public let isEligible: Bool

    /// The stable rule key, for logs, metrics and tests. Nil when eligible.
    public let ruleName: String?

    /// The sentence a member would recognise. Nil when eligible.
    public let memberFacingReason: String?

    /// When the pair becomes eligible again, or nil when nothing clears on a timer.
    public let clearsAt: Date?

    public init(
        isEligible: Bool,
        ruleName: String?,
        memberFacingReason: String?,
        clearsAt: Date?
    ) {
        self.isEligible = isEligible
        self.ruleName = ruleName
        self.memberFacingReason = memberFacingReason
        self.clearsAt = clearsAt
    }

    public init(_ eligibility: AutomaticGreetEligibility) {
        switch eligibility {
        case .eligible:
            self.init(isEligible: true, ruleName: nil, memberFacingReason: nil, clearsAt: nil)
        case .suppressed(let reason):
            self.init(
                isEligible: false,
                ruleName: reason.ruleName,
                memberFacingReason: reason.memberFacingReason,
                clearsAt: reason.clearsAt
            )
        }
    }
}
