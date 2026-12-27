import Foundation

// Response model for `nearbyUsers(location:)` API call
public struct NearbyUsersResponse: Codable {
    public var success: Bool
    public var users: [UserInformation]  // Reusing UserInformation public struct from earlier

    public init(success: Bool, users: [UserInformation]) {
        self.success = success
        self.users = users
    }
}
