import Foundation
import StrongContractClient

/// Create a context, or join the existing one it normalises to.
///
/// Named `createMemberContext` rather than `createContext` on purpose: a
/// company created context and a member created one are different acts, and
/// `ApiController` already serves an older create route. Two endpoints whose
/// paths collide would be resolved by registration order, silently.
public typealias CreateMemberContextRequest =
    Request<CreateMemberContextPayload, ContextCatalogEntry>

extension CreateMemberContextRequest {

    /// Creates a context, or joins the one that already carries that folded name.
    /// The caller cannot tell which happened, and does not need to.
    public static var createMemberContext: Self {
        .init(method: .post)
    }
}
