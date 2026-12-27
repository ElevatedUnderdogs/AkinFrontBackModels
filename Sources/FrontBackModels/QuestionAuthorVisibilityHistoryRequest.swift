import Foundation
import StrongContractClient

/// POST because the question id travels in the body.
public typealias QuestionAuthorVisibilityHistoryRequest = Request<QuestionIdPayload, [AuthorVisibilityAudit]>
extension QuestionAuthorVisibilityHistoryRequest {
    public static var questionAuthorVisibilityHistory: Self { .init(method: .post) }
}
