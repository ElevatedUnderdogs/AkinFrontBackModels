import Foundation
import StrongContractClient

public typealias GetResponsesRequest = Request<ResponsesSpecifications, [Question.Response]>
extension GetResponsesRequest {
    /// Gets responses that have been added to a question.
    public static var getResponses: Self {
        .init(method: .post)
    }
}
