import Foundation

public struct RenameQuestionnairePayload: Codable {
    public let questionnaireId: UUID
    public let title: String

    public init(questionnaireId: UUID, title: String) {
        self.questionnaireId = questionnaireId
        self.title = title
    }
}
