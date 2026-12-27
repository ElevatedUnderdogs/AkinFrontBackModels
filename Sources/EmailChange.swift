import Foundation

public struct EmailChange: Codable {
    public let currentEmail: String
    public let newEmail: String

    public init(currentEmail: String, newEmail: String) {
        self.currentEmail = currentEmail
        self.newEmail = newEmail
    }
}
