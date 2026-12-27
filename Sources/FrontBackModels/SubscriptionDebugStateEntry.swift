import Foundation

/// One subscription row, for the debug state route.
public struct SubscriptionDebugStateEntry: Codable, Hashable, Sendable {
    public let id: UUID
    public let userId: UUID
    public let platform: String
    public let productId: String
    public let originalTransactionId: String
    public let expiresAt: Date?
    public let environment: String
    public let revokedAt: Date?

    public init(
        id: UUID,
        userId: UUID,
        platform: String,
        productId: String,
        originalTransactionId: String,
        expiresAt: Date?,
        environment: String,
        revokedAt: Date?
    ) {
        self.id = id
        self.userId = userId
        self.platform = platform
        self.productId = productId
        self.originalTransactionId = originalTransactionId
        self.expiresAt = expiresAt
        self.environment = environment
        self.revokedAt = revokedAt
    }
}
