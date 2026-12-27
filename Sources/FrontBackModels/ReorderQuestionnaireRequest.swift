import Foundation
import StrongContractClient

public typealias ReorderQuestionnaireRequest = Request<ReorderQuestionnairePayload, StandardPostResponse>
extension ReorderQuestionnaireRequest {
    public static var reorderQuestionnaire: Self { .init(method: .put) }
}
