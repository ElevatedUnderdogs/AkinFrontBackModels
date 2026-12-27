import Foundation

/// What a debug caller wants done to the pair's history before the verdict is computed.
///
/// GOAL_LOOP20 item S-C15, and Scott's standing rule about states that are only reachable through a
/// long real world sequence. A pair cooldown is twenty four hours by default. Without this, testing
/// the release side of the commonest rule in the set means waiting a day, which is not a thing that
/// fits inside a working session, so it would not get tested and the rule would ship unverified.
///
/// Every case is refused unless the server has been told to allow debug routes, and the refusal
/// says so rather than failing quietly.
public enum AutomaticGreetDebugAction: Codable, Hashable, Equatable, Sendable {

    /// Move the pair's last automatic greet far enough into the past that every cooldown has
    /// elapsed. The greet itself is left alone, so the OUTCOME still applies and the release can be
    /// tested per outcome rather than only in general.
    case expireCooldownNow

    /// Put the pair's last automatic greet this many seconds ago, so any point on a cooldown can be
    /// landed on directly, including the second before it clears.
    case setLastGreet(secondsAgo: Double)

    /// Forget that this pair was ever introduced automatically, so the next scan sees a first
    /// introduction.
    case clearPairHistory
}
