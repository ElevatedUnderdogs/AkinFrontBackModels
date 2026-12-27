import Foundation
import StrongContractClient

public typealias DeleteQuestionnaireRequest = Request<QuestionnaireIdPayload, StandardPostResponse>
extension DeleteQuestionnaireRequest {
    public static var deleteQuestionnaire: Self { .init(method: .delete) }
}
