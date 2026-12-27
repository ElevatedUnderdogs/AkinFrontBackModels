import Foundation
import StrongContractClient

public typealias LogoutRequest = Request<Empty, StandardPostResponse>
extension LogoutRequest {
    /// Logs out the current user.
    public static var logout: Self {
        .init(method: .post)
    }
}
