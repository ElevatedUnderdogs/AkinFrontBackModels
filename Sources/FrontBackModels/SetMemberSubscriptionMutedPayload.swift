import Foundation

/// - Parameters:
///   - memberId: The member whose subscription changes.
///   - muted: True to silence it, false to hear it again.
public struct SetMemberSubscriptionMutedPayload: Codable, Hashable, Sendable {
    public let memberId: UUID
    public let muted: Bool

    public init(memberId: UUID, muted: Bool) {
        self.memberId = memberId
        self.muted = muted
    }
}
