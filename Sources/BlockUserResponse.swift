import Foundation

// Response model for `block(user:)` and `block(otherID:shouldBlock:)` API calls
public struct BlockUserResponse: Codable {
    public var success: Bool
    public var blockedUserId: UUID?

    public init(success: Bool, blockedUserId: UUID? = nil) {
        self.success = success
        self.blockedUserId = blockedUserId
    }
}
