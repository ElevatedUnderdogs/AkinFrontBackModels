import Foundation
import StrongContractClient

public typealias LocationUpdateRequest = Request<Location, StandardPostResponse>
extension LocationUpdateRequest {
    /// In order for the system to determine whether two compatible users are close enough to meet up,
    /// the system must know each's approximate location.
    public static var updateLocation: Self {
        .init(method: .post)
    }
}
