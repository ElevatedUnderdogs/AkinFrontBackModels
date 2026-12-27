import Foundation

/// Names another member.
public struct MemberIdPayload: Codable, Hashable, Sendable {
    public let memberId: UUID

    public init(memberId: UUID) {
        self.memberId = memberId
    }
}
