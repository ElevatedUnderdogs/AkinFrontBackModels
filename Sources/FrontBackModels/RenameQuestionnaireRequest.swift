import Foundation
import StrongContractClient

public typealias RenameQuestionnaireRequest = Request<RenameQuestionnairePayload, StandardPostResponse>
extension RenameQuestionnaireRequest {
    public static var renameQuestionnaire: Self { .init(method: .put) }
}
