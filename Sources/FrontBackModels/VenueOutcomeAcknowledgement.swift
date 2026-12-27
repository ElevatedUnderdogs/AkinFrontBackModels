import Foundation

/// What the server says back after recording an outcome.
public struct VenueOutcomeAcknowledgement: Codable, Equatable, Sendable {

    /// The venue's state after the report was applied.
    public let awarenessState: VenueAwarenessState

    /// True when this report changed the stored state. False when it was a duplicate
    /// of one already recorded for the same correlation identifier, which is how the
    /// rating screen answer avoids double counting a card answer.
    public let didChangeState: Bool

    /// How many introductions this venue has now had inside the counting window.
    /// Returned so a test can assert it incremented exactly once.
    public let pitchCountInWindow: Int

    public init(
        awarenessState: VenueAwarenessState,
        didChangeState: Bool,
        pitchCountInWindow: Int
    ) {
        self.awarenessState = awarenessState
        self.didChangeState = didChangeState
        self.pitchCountInWindow = pitchCountInWindow
    }
}
