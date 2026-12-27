import Foundation
import StrongContractClient

public typealias TwoPersonGreetRequest = Request<TwoIDs, TwoPersonGreetResponse>
extension TwoPersonGreetRequest {
    /// Used for manually triggering a "two-person-right-now-meetup" which entails several steps
    /// 1. Server side takes the two ids, and finds the corresponding two users. (Started by this
    ///    `Request`)
    /// 2. Sends a push notification to the client side.
    /// 3. Client side converts the push notification (on both user's client devices) to a Greet
    ///    type.
    /// 4. Client side presents the option to meet the other user in a double blind fashion.
    public static var triggerTwoPersonGreet: Self {
        .init(method: .post)
    }
}
