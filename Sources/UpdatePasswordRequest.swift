import Foundation
import StrongContractClient

public typealias UpdatePasswordRequest = Request<PasswordUpdate, StandardPostResponse>
extension UpdatePasswordRequest {
    /// Updates this user's password.
    public static var updatePassword: Self {
        .init(method: .put)
    }
}
