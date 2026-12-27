import Foundation
import StrongContractClient

public typealias AppVersionCheck = Request<Empty, AppVersionRequirement>
extension AppVersionCheck {

    /// Unauthenticated, so it can be checked at launch before sign-in.
    public static var appVersionRequirement: Self {
        .init(method: .get, assertHasAccessToken: false)
    }
}
