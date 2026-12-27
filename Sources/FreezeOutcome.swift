import Foundation

/// What actually happened to a freeze request. A refusal is a normal outcome
/// here, not an error, because every refusal has its own thing to say to the
/// user and an HTTP error code cannot carry the remaining allowance back.
public enum FreezeOutcome: String, Codable, CaseIterable, Hashable, Sendable {

    /// The hold is now the viewer's.
    case frozen

    /// The viewer's own hold was ended early at their request.
    case released

    /// The viewer has used every freeze in today's allowance.
    case allowanceExhausted

    /// Somebody else already holds this member. First tap wins, and the loser is
    /// told plainly rather than being handed a hold that does nothing.
    case heldByAnother

    /// The member cannot be held because they are not reachable at all.
    case targetUnreachable
}
