import Foundation

public struct PasswordUpdate: Codable {
    public let oldPassword, newPassword: String
    public init(oldPassword: String, newPassword: String) {
        self.oldPassword = oldPassword
        self.newPassword = newPassword
    }
}
