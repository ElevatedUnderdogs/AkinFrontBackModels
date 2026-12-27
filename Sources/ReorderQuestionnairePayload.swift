import Foundation

public struct ReorderQuestionnairePayload: Codable {
    public let questionnaireId: UUID
    public let questionIds: [UUID]

    public init(questionnaireId: UUID, questionIds: [UUID]) {
        self.questionnaireId = questionnaireId
        self.questionIds = questionIds
    }
}
