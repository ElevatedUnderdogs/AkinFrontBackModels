import Foundation
import StrongContractClient

public typealias AddQuestionnaireQuestionRequest = Request<QuestionnaireQuestionPayload, StandardPostResponse>
extension AddQuestionnaireQuestionRequest {
    public static var addQuestionnaireQuestion: Self { .init(method: .post) }
}
