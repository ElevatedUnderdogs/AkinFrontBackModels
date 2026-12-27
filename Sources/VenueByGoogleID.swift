import Foundation
import StrongContractClient

public typealias VenueByGoogleID = Request<String, ImpactVenue?>
extension VenueByGoogleID {

    public static var venueByGoogleID: Self {
        .init(method: .post)
    }
}
