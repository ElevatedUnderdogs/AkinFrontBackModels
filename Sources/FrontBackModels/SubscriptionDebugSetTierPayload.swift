import Foundation

/// - Parameters:
///   - userId: The member whose tier changes.
///   - tier: "free" or a product name.
///   - expiresAt: When the paid tier ends. Nil means no end.
public struct SubscriptionDebugSetTierPayload: Codable, Hashable, Sendable {
    public let userId: UUID
    public let tier: String
    public let expiresAt: Date?

    public init(userId: UUID, tier: String, expiresAt: Date? = nil) {
        self.userId = userId
        self.tier = tier
        self.expiresAt = expiresAt
    }
}
