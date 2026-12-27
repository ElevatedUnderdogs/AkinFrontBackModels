import Foundation
import StrongContractClient

public typealias BrowseContextsRequest = Request<Empty, [BrowseContext]>
extension BrowseContextsRequest {
    public static var browseContexts: Self { .init(method: .get) }
}
