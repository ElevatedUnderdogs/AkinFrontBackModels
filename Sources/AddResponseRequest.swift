import Foundation
import StrongContractClient

public typealias AddResponseRequest = Request<Question.Response, Question.Response>

extension AddResponseRequest {
    /// To deprecate `add(response: Question.Response, questionID: String)`
    /// Add a Response to a question.
    public static var addResponse: Self {
        .init(method: .post)
    }
}
