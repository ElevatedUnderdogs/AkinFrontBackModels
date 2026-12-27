import Foundation
import StrongContractClient

public typealias PasswordlessAuthenticationRequest = Request<PasswordlessAuthentication, StandardPostResponse>
extension PasswordlessAuthenticationRequest {
    /// Used to reset the password.
    public static var passwordlessAuthentication: Self {
        .init(method: .post)
    }
}
