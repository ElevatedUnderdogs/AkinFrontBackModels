import Foundation
import StrongContractClient

/// POST /reset-password
/// Sent after the user has clicked the link and entered a new password.
/// If the token is valid and not expired, the server resets their password.
public typealias ResetPassword = Request<ResetPasswordRequest, StandardPostResponse>

extension ResetPassword {
    public static var resetPassword: Self {
        .init(method: .post)
    }
}
