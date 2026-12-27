import Foundation

// Response model for `responses(question:context:)` and `responses(search:question:context:)` API calls
public struct QuestionResponsesResponse: Codable {
    public var success: Bool
    public var responses: [QuestionResponse]

    public init(success: Bool, responses: [QuestionResponse]) {
        self.success = success
        self.responses = responses
    }
}
