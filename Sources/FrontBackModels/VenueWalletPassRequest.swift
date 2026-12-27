import Foundation
import StrongContractClient

/// `POST /api/venues/walletPass` answers with the signed `.pkpass` bytes, not JSON.
public typealias VenueWalletPassRequest = Request<VenueWalletPassPayload, Data>
extension VenueWalletPassRequest {
    public static var venueWalletPass: Self {
        .init(path: "api/venues/walletPass", method: .post, mimType: .octetStream, assertHasAccessToken: false)
    }
}
