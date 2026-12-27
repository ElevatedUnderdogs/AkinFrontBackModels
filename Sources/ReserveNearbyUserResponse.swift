import Foundation

public struct ReserveNearbyUserResponse: Codable, Hashable, Equatable, Sendable {

    public let targetUserID: UUID
    public let outcome: ReserveOutcome

    /// That member's resulting state from the caller's side, carrying the
    /// caller's own place in the queue.
    public let interaction: NearbyInteractionState

    /// The caller's counters after this request settled.
    public let selfStatus: NearbySelfStatus

    public init(
        targetUserID: UUID,
        outcome: ReserveOutcome,
        interaction: NearbyInteractionState,
        selfStatus: NearbySelfStatus
    ) {
        self.targetUserID = targetUserID
        self.outcome = outcome
        self.interaction = interaction
        self.selfStatus = selfStatus
    }
}
