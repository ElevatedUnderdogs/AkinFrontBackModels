import Foundation
import StrongContractClient

public typealias DeleteMyQuestionnaireAnswersRequest = Request<QuestionnaireIdPayload, StandardPostResponse>
extension DeleteMyQuestionnaireAnswersRequest {
    public static var deleteMyQuestionnaireAnswers: Self { .init(method: .delete) }
}
