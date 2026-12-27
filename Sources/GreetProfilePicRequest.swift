import Foundation
import StrongContractClient

public typealias GreetProfilePicRequest = Request<UUID, Data>
extension GreetProfilePicRequest {

    public static var greetProfilePic: Self {
        // This is marked as post because we send the uuid through the body for security reasons
        // Even though the state doesn't change.  A trade off in "restfulness" its fine.
        .init(method: .post, mimType: .octetStream)
    }
}
