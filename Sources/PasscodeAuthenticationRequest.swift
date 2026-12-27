import Foundation
import StrongContractClient

public typealias PasscodeAuthenticationRequest = Request<PasscodePayload, StandardPostResponse>
extension PasscodeAuthenticationRequest {
    /// Used to reset the password.
    public static var passcodeAuthentication: Self {
        .init(method: .post)
    }
}
