import Foundation
import StrongContractClient

public typealias AvailabilityPauseRequest = Request<AvailabilityPausePayload, AvailabilityPauseResponse>

extension AvailabilityPauseRequest {

    /// Raises or clears the caller's own availability pause. While it stands the
    /// caller reads as unavailable in everybody else's nearby list, and the
    /// caller alone decides when it comes down.
    public static var availabilityPause: Self {
        .init(method: .post)
    }
}
