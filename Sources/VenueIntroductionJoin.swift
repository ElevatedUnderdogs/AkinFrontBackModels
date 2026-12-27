import Foundation
import StrongContractClient

/// A venue generating a referral code of their own, from inside the App Clip.
public typealias VenueIntroductionJoin = Request<VenueJoinReport, VenueJoinResponse>
extension VenueIntroductionJoin {

    public static var venueIntroductionJoin: Self {
        .init(method: .post, assertHasAccessToken: false)
    }
}
