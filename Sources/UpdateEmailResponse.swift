import Foundation

// Response model for `updateEmail(new:password:)`, `updateCourtesyCallSetting(allows:)`,
// `update(oldPassword:newPassword:savedEmail:)` API calls
public struct UpdateEmailResponse: Codable {
    public var success: Bool
    public var message: String?

    public init(success: Bool, message: String? = nil) {
        self.success = success
        self.message = message
    }
}
