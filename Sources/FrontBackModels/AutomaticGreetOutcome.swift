import Foundation

// MARK: - How the pair's last automatic greet ended

/// The outcome of the pair's most recent automatic greet, which decides how long they wait.
///
/// `unknown` is not a failure state. It is the honest answer while a greet is still open or when
/// the events do not say, and it is what `AutomaticGreetCooldownPolicy.defaultCooldown` is for.
public enum AutomaticGreetOutcome: String, Codable, Sendable, Hashable, CaseIterable {

    /// Either member said no.
    case declined

    /// It timed out with at least one member never answering.
    case expiredUnanswered

    /// Somebody opted in and then left before they met.
    case endedEarly

    /// They confirmed they met.
    case met

    /// Still open, or the events do not say.
    case unknown
}
