import Foundation

/// Names one context.
public struct ContextIdPayload: Codable, Hashable, Sendable {
    public let contextId: UUID

    public init(contextId: UUID) {
        self.contextId = contextId
    }
}
