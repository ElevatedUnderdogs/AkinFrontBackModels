import Foundation
import StrongContractClient

// pages
public typealias GetGreetedUsersRequest = Request<Int, [ClientGreetingSettings]>
extension GetGreetedUsersRequest {
    /// Returns a list of users that are blocked by this user.
    public static var getGreetedUsers: Self {
        .init(method: .post)  // POST, so the page number travels in the body.
    }
}
