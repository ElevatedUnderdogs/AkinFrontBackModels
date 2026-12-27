import Foundation

/// - Parameter userId: The member whose subscriptions to list.
public struct SubscriptionDebugStatePayload: Codable, Hashable, Sendable {
    public let userId: UUID

    public init(userId: UUID) {
        self.userId = userId
    }
}
