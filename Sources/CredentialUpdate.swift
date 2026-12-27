import Foundation

public struct CredentialUpdate: Codable {
    public let newEmail, password: String
    public init(newEmail: String, password: String) {
        self.newEmail = newEmail
        self.password = password
    }
}
