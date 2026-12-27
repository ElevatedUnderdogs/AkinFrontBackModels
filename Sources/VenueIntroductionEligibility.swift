import Foundation
import StrongContractClient

// MARK: - Venue introduction (VENUE_PARTNERSHIP_GOAL_LOOP.md Phase 3)

/// Asks whether the introduction card may be shown for the venue a greet happened
/// at, and returns everything the card needs to render honestly when it may.
///
/// Keyed on the greet rather than on a venue identifier because the client's
/// `Venue` carries no id, so only the server can name the venue unambiguously. See
/// `docs/VENUE_GROUND_TRUTH.md` section 3.1 in the akin repo.
public typealias VenueIntroductionEligibility = Request<VenueEligibilityRequest, VenueEligibilityResponse>
extension VenueIntroductionEligibility {

    public static var venueIntroductionEligibility: Self {
        .init(method: .post)
    }
}
