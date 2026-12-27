import Foundation
import StrongContractClient

// pages
public typealias GetBlockedUsersRequest = Request<Int, [GreetedUser]>
extension GetBlockedUsersRequest {
    /// Returns a list of users that are blocked by this user.
    public static var getBlockedUsers: Self {
        .init(method: .post)  // POST, so the page number travels in the body.
    }
}
