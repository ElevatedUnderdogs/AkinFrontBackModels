import Foundation
import StrongContractClient

/// POST because the questionnaire id travels in the body.
public typealias QuestionnaireDetailRequest = Request<QuestionnaireIdPayload, QuestionnaireDetail>
extension QuestionnaireDetailRequest {
    public static var questionnaireDetail: Self { .init(method: .post) }
}
