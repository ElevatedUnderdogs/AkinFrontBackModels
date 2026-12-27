import Foundation

// Assuming a response model for the commented-out `prefetchUser(for:)` URL creation function
public struct PrefetchUserForResponse: Codable {
    public var success: Bool
    public var users: [UserDetail]

    public init(success: Bool, users: [UserDetail]) {
        self.success = success
        self.users = users
    }
}
