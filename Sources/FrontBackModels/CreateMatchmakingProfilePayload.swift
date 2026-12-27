import Foundation

/// - Parameters:
///   - contextId: The context the new profile belongs to.
///   - name: What the member calls it.
public struct CreateMatchmakingProfilePayload: Codable, Hashable, Sendable {
    public let contextId: UUID
    public let name: String

    public init(contextId: UUID, name: String) {
        self.contextId = contextId
        self.name = name
    }
}
