import Foundation
import StrongContractClient

public typealias SilentPushLocationUpdatesRequest = Request<ShouldEnableSilentPushNoticeUpdates, StandardPostResponse>
extension SilentPushLocationUpdatesRequest {
    /// Disables/enables silent push notification updates.
    public static var shouldUpdateLocation: Self {
        .init(method: .post)
    }
}
