import Foundation

public struct BrowseContext: Codable, Hashable, Sendable {
    public let contextId: UUID
    public let adoptionCount: Int

    public init(contextId: UUID, adoptionCount: Int) {
        self.contextId = contextId
        self.adoptionCount = adoptionCount
    }
}
