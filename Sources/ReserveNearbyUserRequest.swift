import Foundation
import StrongContractClient

public typealias ReserveNearbyUserRequest = Request<ReserveNearbyUserPayload, ReserveNearbyUserResponse>

extension ReserveNearbyUserRequest {

    /// Appends the caller to the end of one member's reservation queue, or
    /// removes them from it.
    public static var reserveNearbyUser: Self {
        .init(method: .post)
    }
}
