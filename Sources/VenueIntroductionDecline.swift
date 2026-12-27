import Foundation
import StrongContractClient

/// A venue declining its scanned introduction. Unauthenticated, like the scan.
public typealias VenueIntroductionDecline = Request<VenueScanReport, VenueScanResponse>
extension VenueIntroductionDecline {

    public static var venueIntroductionDecline: Self {
        .init(method: .post, assertHasAccessToken: false)
    }
}
