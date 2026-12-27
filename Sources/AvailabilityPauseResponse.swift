import Foundation

public struct AvailabilityPauseResponse: Codable, Hashable, Equatable, Sendable {

    /// The caller's status after the change.
    public let selfStatus: NearbySelfStatus

    public init(selfStatus: NearbySelfStatus) {
        self.selfStatus = selfStatus
    }
}
