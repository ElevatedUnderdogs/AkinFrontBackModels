import Foundation
import StrongContractClient

/// The user's own record of what their introductions produced.
///
/// The intrinsic arm of the motivation experiment has no reward, so this view is
/// its entire mechanism. It has to be real: a user with no introductions sees an
/// honest empty state rather than a seeded example.
public typealias VenueIntroductionHistory = Request<Empty, VenueIntroductionHistoryResponse>
extension VenueIntroductionHistory {

    public static var venueIntroductionHistory: Self {
        .init(method: .post)
    }
}
