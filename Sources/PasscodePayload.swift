import Foundation

/// I need to check if this is used for the email verification..
public struct PasscodePayload: Codable {
    public let email, passcode: String
    public init(email: String, passcode: String) {
        self.email = email
        self.passcode = passcode
    }
}
