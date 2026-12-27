import Foundation
import StrongContractClient

public typealias AddResponsesRequest = Request<AddResponsePayload, [Question.Response]>

extension AddResponsesRequest {
    /// To deprecate `add(response: Question.Response, questionID: String)`
    /// Add a Response to a question.
    public static var addResponses: Self {
        .init(method: .post)
    }
}
