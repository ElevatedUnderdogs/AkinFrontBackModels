import Foundation
import StrongContractClient

public typealias VenueAutocompleteRequest = Request<VenueAutocompletePayload, VenueAutocompleteResponse>
extension VenueAutocompleteRequest {
    public static var venueAutocomplete: Self { .init(method: .post, assertHasAccessToken: false) }
}
