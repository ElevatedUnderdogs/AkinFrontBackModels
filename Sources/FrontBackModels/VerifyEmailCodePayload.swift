import Foundation

/// - Parameters:
///   - email: The address the code was sent to.
///   - code: The code the member typed.
public struct VerifyEmailCodePayload: Codable, Hashable, Sendable {
    public let email: String
    public let code: String

    public init(email: String, code: String) {
        self.email = email
        self.code = code
    }
}
