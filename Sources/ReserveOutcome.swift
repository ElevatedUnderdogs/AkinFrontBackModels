import Foundation

public enum ReserveOutcome: String, Codable, CaseIterable, Hashable, Sendable {

    /// The caller is now in the queue. Their place is in `interaction`.
    case reserved

    /// The caller left the queue at their own request.
    case cancelled

    /// The caller already holds as many reservations as they are allowed.
    case allowanceExhausted

    /// The caller was already in this queue. Idempotent, and the existing place
    /// is returned unchanged rather than the caller being moved to the back for
    /// tapping twice.
    case alreadyQueued

    /// The member became greetable between the cell rendering and the tap
    /// landing, so there is nothing to queue for. The client opens the greet
    /// instead.
    case targetAvailableNow

    /// A reservation cannot be held for this member: they are out of range, or
    /// they are no longer a candidate at all.
    case targetNotReservable
}
