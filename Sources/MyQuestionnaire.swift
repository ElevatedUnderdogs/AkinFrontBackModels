import Foundation

public struct MyQuestionnaire: Codable, Hashable, Sendable, Identifiable {

    public var id: UUID { questionnaireId }
    public let questionnaireId: UUID
    public let title: String
    public let contextId: UUID
    /// The stored raw value, so the author's own list can report what readers will see
    /// without a second call per row.
    public let authorVisibility: String
    /// How many questions it holds. Zero is a real and expected value: item 4.4 exists so a
    /// member can name a questionnaire first and fill it afterwards.
    public let questionCount: Int

    public init(
        questionnaireId: UUID,
        title: String,
        contextId: UUID,
        authorVisibility: String,
        questionCount: Int
    ) {
        self.questionnaireId = questionnaireId
        self.title = title
        self.contextId = contextId
        self.authorVisibility = authorVisibility
        self.questionCount = questionCount
    }
}
