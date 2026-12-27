import Foundation
import StrongContractClient

public typealias GetContextsRequest = Request<Empty, [Context]>
extension GetContextsRequest {

    /// Get the contexts.
    public static var getContexts: Self {
        .init(method: .get)
    }
}
