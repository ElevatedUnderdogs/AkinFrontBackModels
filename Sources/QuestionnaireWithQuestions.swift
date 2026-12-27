import Foundation

public struct QuestionnaireWithQuestions: Codable, Hashable, Sendable, Identifiable {
    public let id: UUID
    public let title: String
    /// Null when the author is not disclosed to this reader (swath N3 item 6.5).
    ///
    /// Optional on purpose. Two of these three types are served only to the creator, where the
    /// value is always present, and it would be easy to argue they do not need it. They do: the
    /// grep in item 6.5 exists because "this endpoint is creator only" is a fact about today's
    /// route table, and the type is what keeps it true after somebody adds tomorrow's.
    public let creatorId: UUID?
    public let contextId: UUID
    public let authorVisibility: String
    public let questionIds: [UUID]

    public init(
        id: UUID,
        title: String,
        creatorId: UUID?,
        contextId: UUID,
        authorVisibility: String,
        questionIds: [UUID]
    ) {
        self.id = id
        self.title = title
        self.creatorId = creatorId
        self.contextId = contextId
        self.authorVisibility = authorVisibility
        self.questionIds = questionIds
    }
}
