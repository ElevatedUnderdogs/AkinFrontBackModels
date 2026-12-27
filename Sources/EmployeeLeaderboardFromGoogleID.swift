import Foundation
import StrongContractClient

/// A venue's employee leaderboard, by the venue's Google place. The path comes from the name, so
/// this one is named for what it looks up by, which keeps it apart from `employeeLeaderboard`.
public typealias EmployeeLeaderboardFromGoogleID = Request<PlaceSuggestion, VenueImpactSummary>
extension EmployeeLeaderboardFromGoogleID {

    public static var employeeLeaderboardFromGoogleID: Self {
        .init(method: .post)
    }
}
