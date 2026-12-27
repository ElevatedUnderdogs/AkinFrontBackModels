import Foundation

// Response model for `change(email:to:)` API call
public struct ChangeEmailResponse: Codable {
    public var success: Bool
    public var message: String?

    public init(success: Bool, message: String? = nil) {
        self.success = success
        self.message = message
    }
}
