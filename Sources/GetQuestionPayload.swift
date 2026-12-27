import Foundation

public struct GetQuestionPayload: Codable {
    public let questionID: UUID
    public let responseID: UUID?

    public init(questionID: UUID, responseID: UUID?) {
        self.questionID = questionID
        self.responseID = responseID
    }
}
