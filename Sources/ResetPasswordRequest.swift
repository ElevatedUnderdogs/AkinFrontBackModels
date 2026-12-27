import Foundation

/// Request sent from the client after the user clicks the reset link.
/// This contains the token (from the email) and the new password they want to set.
///
/// The token is verified, the password is updated, and the token is invalidated.
public struct ResetPasswordRequest: Codable {

    public let token: String
    public let newPassword: String

    public init(token: String, newPassword: String) {
        self.token = token
        self.newPassword = newPassword
    }
}
