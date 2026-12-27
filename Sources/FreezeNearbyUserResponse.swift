import Foundation

public struct FreezeNearbyUserResponse: Codable, Hashable, Equatable, Sendable {

    public let targetUserID: UUID
    public let outcome: FreezeOutcome

    /// The resulting state of that member from the viewer's side, so the cell
    /// can be updated from the response alone without a refetch.
    public let interaction: NearbyInteractionState

    /// The viewer's own counters after this request settled.
    public let selfStatus: NearbySelfStatus

    public init(
        targetUserID: UUID,
        outcome: FreezeOutcome,
        interaction: NearbyInteractionState,
        selfStatus: NearbySelfStatus
    ) {
        self.targetUserID = targetUserID
        self.outcome = outcome
        self.interaction = interaction
        self.selfStatus = selfStatus
    }
}
