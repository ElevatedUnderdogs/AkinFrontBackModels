import Foundation

public struct RelationUpdatePayload: Codable, Hashable, Equatable {
    public var otherUserID: UUID
    public var relationUpdate: RelationUpdate

    public init(otherUserID: UUID, relationUpdate: RelationUpdate) {
        self.otherUserID = otherUserID
        self.relationUpdate = relationUpdate
    }
}
