import Foundation
import StrongContractClient

/// A venue's employee leaderboard, by the venue's own id. Looking a venue up by its id is the
/// default, so this one carries the plain name.
public typealias EmployeeLeaderboard = Request<UUID, VenueImpactSummary>
extension EmployeeLeaderboard {

    public static var employeeLeaderboard: Self {
        .init(method: .post)
    }
}
