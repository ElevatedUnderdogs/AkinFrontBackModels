import Foundation
import StrongContractClient

public typealias SubscribeToQuestionnaireRequest = Request<QuestionnaireIdPayload, StandardPostResponse>
extension SubscribeToQuestionnaireRequest {
    public static var subscribeToQuestionnaire: Self { .init(method: .post) }
}
