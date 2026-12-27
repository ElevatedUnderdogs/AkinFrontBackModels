import Foundation
import StrongContractClient

public typealias SetQuestionAuthorVisibilityRequest = Request<SetQuestionAuthorVisibilityPayload, StandardPostResponse>
extension SetQuestionAuthorVisibilityRequest {
    public static var setQuestionAuthorVisibility: Self { .init(method: .put) }
}
