//
//public typealias UpdateGreetRequest = Request<PayloadWithEvent<Greet>, Greet>
//extension UpdateGreetRequest {
//    /// Send other user updates to the Greet. For example, if the user exceeded the range of the meetup location.
//    /// Look to the Greet Unit tests to get a sense of which combination of events create which outcomes.
//    /// - Parameters:
//    ///   - payload: Sends the current greet (Meet up object) updated by the user information.
//    ///   - response: Returns a Greet that is updated by the other user information.
//    public static var updateGreet: Self {
//        .init(method: .put)
//    }
//}
//
//public typealias UpdateMidGreetSettings = Request<PayloadWithEvent<Greet.Settings>, StandardPostResponse>
//extension UpdateMidGreetSettings {
//    /// Deprecates: `URLRequest.update(midGreetSettings: self.greet.thisSettings)?.post.task()`
//    /// There are multiple phases and permutations that users go through during the meetup process.
//    /// This sends the user's intention to conclude the greet either because the users met up, or because this user wants to reject the meetup.
//    public static var updateMidGreetSettings: Self {
//        .init(method: .put)
//    }
//}

public typealias CheckForActiveGreet = Request<Empty, Greet.Notification?>

extension CheckForActiveGreet {

    public static var checkForActiveGreet: Self {
        .init(method: .get)
    }
}
