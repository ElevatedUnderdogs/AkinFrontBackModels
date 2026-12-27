import Foundation
import StrongContractClient

/// Records what happened when a customer introduced Map Mates to a venue.
///
/// Accepts all five outcomes including `skipped`, because a customer choosing not
/// to introduce it is an answer about the moment, and because the card was shown
/// either way, which spends the venue's pitch budget.
public typealias VenueIntroductionOutcome = Request<VenueOutcomeReport, VenueOutcomeAcknowledgement>
extension VenueIntroductionOutcome {

    public static var venueIntroductionOutcome: Self {
        .init(method: .post)
    }
}
