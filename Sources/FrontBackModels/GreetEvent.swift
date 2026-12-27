import Foundation

public struct GreetEvent: Codable, Sendable, Hashable {

    /// Stable identity for this event (idempotency, debugging).
    public let eventID: UUID

    public let greetID: UUID

    /// Monotonic ordering number assigned by the server, scoped to greetID.
    public let serverSequenceNumber: Int

    /// The user who authored the action.
    public let actorUserID: UUID

    /// Server-side timestamp.
    public let serverDate: Date

    /// Client Date

    /// Domain action.
    public let action: GreetAction

    public init(
        eventID: UUID = .init(),
        serverSequenceNumber: Int,
        actorUserID: UUID,
        serverDate: Date,
        action: GreetAction,
        greetID: UUID
    ) {
        self.eventID = eventID
        self.serverSequenceNumber = serverSequenceNumber
        self.actorUserID = actorUserID
        self.serverDate = serverDate
        self.action = action
        self.greetID = greetID
    }
}
