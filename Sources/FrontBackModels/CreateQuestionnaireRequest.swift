import Foundation
import StrongContractClient

// MARK: - Questionnaires

public typealias CreateQuestionnaireRequest = Request<CreateQuestionnairePayload, CreatedQuestionnaire>
extension CreateQuestionnaireRequest {
    public static var createQuestionnaire: Self { .init(method: .post) }
}
