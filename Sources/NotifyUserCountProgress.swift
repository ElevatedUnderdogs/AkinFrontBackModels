import Foundation
import StrongContractClient

public typealias NotifyUserCountProgress = Request<NearbyEmptyStateSubmitPayload, StandardPostResponse>

extension NotifyUserCountProgress {

    /// This endpoint is designed to receive user information to maintain ongoing engagement
    /// when there
    /// aren't many users
    /// yet.  This is to attempt to solve the chicken and the egg problem.
    public static var submitBenchmarkNotificationPreferences: Self {
        .init(method: .post)
    }
}
