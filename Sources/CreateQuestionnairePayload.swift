import Foundation

public struct CreateQuestionnairePayload: Codable {
    public let title: String
    public let contextId: UUID
    public let questionIds: [UUID]?
    public let authorVisibility: String?

    public init(title: String, contextId: UUID, questionIds: [UUID]?, authorVisibility: String?) {
        self.title = title
        self.contextId = contextId
        self.questionIds = questionIds
        self.authorVisibility = authorVisibility
    }
}
