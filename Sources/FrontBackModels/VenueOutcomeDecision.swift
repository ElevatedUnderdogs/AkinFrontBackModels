import Foundation

/// What to do with one reported outcome.
public struct VenueOutcomeDecision: Equatable, Sendable {

    /// Whether the row's answer is replaced.
    public let writesTheAnswer: Bool

    /// Why, in one sentence, for a log line and for a reader.
    public let reason: String
}
