import Foundation
import StrongContractClient

public typealias MetersWillingToTravelRequest = Request<Int, StandardPostResponse>
extension MetersWillingToTravelRequest {
    /// This updates the meters a user is willing to travel for a greet/in-person meetup.
    public static var setMetersWillingToTravel: Self {
        .init(method: .post)
    }
}
