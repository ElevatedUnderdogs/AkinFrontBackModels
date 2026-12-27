import Foundation

/// Join or leave the queue of people waiting to meet one member.
public struct ReserveNearbyUserPayload: Codable, Hashable, Equatable, Sendable {

    public let targetUserID: UUID

    /// `true` leaves the queue instead of joining it.
    public let cancel: Bool

    public init(targetUserID: UUID, cancel: Bool = false) {
        self.targetUserID = targetUserID
        self.cancel = cancel
    }
}
