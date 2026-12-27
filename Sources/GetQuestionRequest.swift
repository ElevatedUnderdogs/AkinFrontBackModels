import Foundation
import StrongContractClient

public typealias GetQuestionRequest = Request<GetQuestionPayload, Question>
extension GetQuestionRequest {

    /// Gets questions for the matchmaking questionnaire.
    public static var getQuestion: Self {
        .init(method: .post)
    }
}
