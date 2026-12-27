import Foundation
import StrongContractClient

public typealias NearbyEmptyState = Request<Empty, NearbyEmptyStateResponse>
extension NearbyEmptyState {

    /// When a user signed up to an area with few users, we can send some details as part
    /// of a pitch to convince  them to stay engaged in anticipation.
    public static var nearbyEmptyStateDetails: Self {
        .init(method: .get)
    }
}
