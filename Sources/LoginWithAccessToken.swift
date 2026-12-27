import Foundation
import StrongContractClient

public typealias LoginWithAccessToken = Request<Empty, LoginResponse>
extension LoginWithAccessToken {

    /// Purpose: Verifies the validity of an existing access token to allow the user to reauthenticate
    /// without re-entering credentials.
    public static var loginWithAccessToken: Self {
        .init(method: .post)
    }
}
