import Foundation
import StrongContractClient

/// The caller's own contexts, DERIVED from the questions they answered.
public typealias MyContextsRequest = Request<Empty, [MemberContextEntry]>

extension MyContextsRequest {

    /// The caller's own contexts, derived from the questions they answered in each.
    /// No hand curated membership table stands behind it.
    public static var myContexts: Self {
        .init(method: .post)
    }
}
