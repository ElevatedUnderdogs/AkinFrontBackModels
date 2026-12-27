import Foundation
import StrongContractClient

public typealias GreetRatingRequest = Request<Rating, RateResponse>
extension GreetRatingRequest {
    /// After a Greet/two-person-meetup concludes (either one opts to end the meetup or both users
    /// met up and concluded),
    /// then each user may send in their rating of how well the greet went.
    public static var rateGreet: Self {
        .init(method: .post)
    }
}
