import Foundation

public struct QuestionSummary: Codable, Hashable, Sendable, Identifiable {

    public var id: UUID { questionId }
    public let questionId: UUID
    public let text: String

    public init(questionId: UUID, text: String) {
        self.questionId = questionId
        self.text = text
    }
}
