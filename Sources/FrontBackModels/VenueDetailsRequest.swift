import Foundation
import StrongContractClient

/// POST because the place identifier travels in the body.
public typealias VenueDetailsRequest = Request<VenueDetailsPayload, VenueDetailsResponse>
extension VenueDetailsRequest {
    public static var venueDetails: Self { .init(method: .post, assertHasAccessToken: false) }
}
