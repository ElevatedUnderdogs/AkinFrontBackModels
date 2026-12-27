import Foundation

// Response model for `hide(me:)` API call
public struct HideMeResponse: Codable {
    public var success: Bool
    public var message: String?

    public init(success: Bool, message: String? = nil) {
        self.success = success
        self.message = message
    }
}
