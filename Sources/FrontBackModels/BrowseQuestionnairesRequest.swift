import Foundation
import StrongContractClient

/// POST because the paging travels in the body.
public typealias BrowseQuestionnairesRequest = Request<BrowseQuestionnairesPayload, [BrowseQuestionnaire]>
extension BrowseQuestionnairesRequest {
    public static var browseQuestionnaires: Self { .init(method: .post) }
}
