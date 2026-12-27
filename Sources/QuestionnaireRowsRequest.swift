import Foundation
import StrongContractClient

public typealias QuestionnaireRowsRequest =
    Request<QuestionnaireRowsPayload, [QuestionnaireRowSummary]>

extension QuestionnaireRowsRequest {

    /// The questionnaire rows to list, for one context or for all of them. A nil
    /// context means everything, which is the reading that cannot silently empty a screen.
    public static var questionnaireRows: Self {
        .init(method: .post)
    }
}
