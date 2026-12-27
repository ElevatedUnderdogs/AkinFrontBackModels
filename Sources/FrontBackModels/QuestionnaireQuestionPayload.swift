import Foundation

/// Names one question inside one questionnaire.
public struct QuestionnaireQuestionPayload: Codable, Hashable, Sendable {
    public let questionnaireId: UUID
    public let questionId: UUID

    public init(questionnaireId: UUID, questionId: UUID) {
        self.questionnaireId = questionnaireId
        self.questionId = questionId
    }
}
