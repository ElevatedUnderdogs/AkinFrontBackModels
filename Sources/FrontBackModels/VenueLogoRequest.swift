import Foundation
import StrongContractClient

/// The server finds the logo so no Google key and no website scraping live in a client.
public typealias VenueLogoRequest = Request<VenueLogoPayload, VenueLogoResponse>
extension VenueLogoRequest {
    public static var venueLogo: Self { .init(method: .post, assertHasAccessToken: false) }
}
