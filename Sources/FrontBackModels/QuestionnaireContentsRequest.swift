import Foundation
import StrongContractClient

/// POST because the questionnaire id travels in the body.
public typealias QuestionnaireContentsRequest = Request<QuestionnaireIdPayload, QuestionnaireWithQuestions>
extension QuestionnaireContentsRequest {
    public static var questionnaireContents: Self { .init(method: .post) }
}
