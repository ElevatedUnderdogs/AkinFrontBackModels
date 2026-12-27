import Foundation
import StrongContractClient

public typealias RemoveQuestionnaireQuestionRequest = Request<QuestionnaireQuestionPayload, StandardPostResponse>
extension RemoveQuestionnaireQuestionRequest {
    public static var removeQuestionnaireQuestion: Self { .init(method: .delete) }
}
