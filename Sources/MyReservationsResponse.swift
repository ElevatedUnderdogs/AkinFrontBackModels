import Foundation

public struct MyReservationsResponse: Codable, Hashable, Equatable, Sendable {

    public let reservations: [ReservationSummary]
    public let selfStatus: NearbySelfStatus

    public init(reservations: [ReservationSummary], selfStatus: NearbySelfStatus) {
        self.reservations = reservations
        self.selfStatus = selfStatus
    }
}
