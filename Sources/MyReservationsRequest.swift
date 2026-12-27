import Foundation
import StrongContractClient

public typealias MyReservationsRequest = Request<Empty, MyReservationsResponse>

extension MyReservationsRequest {

    /// Every reservation the caller currently holds, with their place in each
    /// queue.
    public static var myReservations: Self {
        .init(method: .post)
    }
}
