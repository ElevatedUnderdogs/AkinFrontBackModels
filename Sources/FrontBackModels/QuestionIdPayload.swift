import Foundation

/// Names one question.
public struct QuestionIdPayload: Codable, Hashable, Sendable {
    public let questionId: UUID

    public init(questionId: UUID) {
        self.questionId = questionId
    }
}
