import Foundation

// Response model for `questions(search:type:page:context:required:)` API call
public struct QuestionsResponse: Codable {
    public var success: Bool
    public var questions: [Question]

    // Reusing Question public struct from earlier

    public init(success: Bool, questions: [Question]) {
        self.success = success
        self.questions = questions
    }
}
