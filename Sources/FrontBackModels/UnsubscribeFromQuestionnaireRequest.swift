import Foundation
import StrongContractClient

public typealias UnsubscribeFromQuestionnaireRequest = Request<QuestionnaireIdPayload, StandardPostResponse>
extension UnsubscribeFromQuestionnaireRequest {
    public static var unsubscribeFromQuestionnaire: Self { .init(method: .delete) }
}
