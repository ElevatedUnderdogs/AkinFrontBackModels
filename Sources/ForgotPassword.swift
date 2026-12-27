import Foundation
import StrongContractClient

/// POST /forgot-password
/// Client submits this to start the password reset flow.
/// Server replies with success regardless of whether the email exists.
public typealias ForgotPassword = Request<String, StandardPostResponse>

extension ForgotPassword {

    /// Request sent from the client to initiate a password reset email.
    /// The user provides only their email. If the account exists,
    /// a one-time reset link is emailed to them.
    ///
    /// This route is anonymous (no login required).
    public static var forgotPassword: Self {
        .init(method: .post)
    }

    /// Registers a new user.
    public static var resendVerification: Self {
        .init(method: .post)
    }
}
