import Foundation
import StrongContractClient

public typealias ManualGreetRequest = Request<GreetID, ManualGreetResponse>
extension ManualGreetRequest {
    /// When a user taps on a nearby user, they can attempt to initiate a manual Greet.
    /// Or a meetup triggered by one user tapping on another nearby user in a list.
    public static var manualGreet: Self {
        .init(method: .post)
    }
}
