import Foundation

public struct AddResponsePayload: Codable {
    public let questionText: String
    public let responses: [Question.Response]

    public init(questionText: String, responses: [Question.Response]) {
        self.questionText = questionText
        self.responses = responses
    }
}
