import Foundation
import StrongContractClient

public typealias FreezeNearbyUserRequest = Request<FreezeNearbyUserPayload, FreezeNearbyUserResponse>

extension FreezeNearbyUserRequest {

    /// Places or releases a short exclusive hold on a nearby member, which pins
    /// their position in the caller's list and keeps other viewers from opening
    /// a greet with them until it lapses.
    public static var freezeNearbyUser: Self {
        .init(method: .post)
    }
}
