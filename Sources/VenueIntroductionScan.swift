import Foundation
import StrongContractClient

/// A venue scanning a customer's code.
///
/// Unauthenticated, because the venue has no account and the entire value of the
/// branch is that they do not need one to see their own number.
public typealias VenueIntroductionScan = Request<VenueScanReport, VenueScanResponse>
extension VenueIntroductionScan {

    public static var venueIntroductionScan: Self {
        .init(method: .post, assertHasAccessToken: false)
    }
}
