import Foundation


/// A cluster of semantically-equivalent questions, labelled by the meaning at its centroid. Members
/// are questions that answer the same underlying thing, so answering one can stand in for the rest.
public struct SemanticFamily: Codable, Hashable, Identifiable {
    public let id: UUID
    public let memberQuestionIDs: [UUID]
    public let centroidLabel: String

    public init(id: UUID, memberQuestionIDs: [UUID], centroidLabel: String) {
        self.id = id
        self.memberQuestionIDs = memberQuestionIDs
        self.centroidLabel = centroidLabel
    }
}
