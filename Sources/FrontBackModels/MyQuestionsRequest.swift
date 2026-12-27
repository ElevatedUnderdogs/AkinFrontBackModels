import Foundation
import StrongContractClient

/// POST because the paging travels in the body.
public typealias MyQuestionsRequest = Request<MyQuestionsPayload, [QuestionSummary]>
extension MyQuestionsRequest {
    public static var myQuestions: Self { .init(method: .post) }
}
