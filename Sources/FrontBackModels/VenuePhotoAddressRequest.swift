import Foundation
import StrongContractClient

/// The server asks Google for the image address so the key stays on the server.
public typealias VenuePhotoAddressRequest = Request<VenuePhotoAddressPayload, VenuePhotoAddressResponse>
extension VenuePhotoAddressRequest {
    public static var venuePhotoAddress: Self { .init(method: .post, assertHasAccessToken: false) }
}
