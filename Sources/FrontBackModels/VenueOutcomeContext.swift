import Foundation

// MARK: - Whether one report is written at all

/// Everything the write rules need to decide, gathered in one place.
///
/// This used to decide where the venue moved as well, from a snapshot each row kept
/// of what its own answer displaced. It no longer does: ``VenueAwarenessFold``
/// computes the venue's state from every row as it stands, so the only question
/// left here is whether THIS report replaces what THIS row already says.
///
/// What that deletes is the point. There is no displaced snapshot, no record of
/// which row owns the state, no fact about whether another row holds a refusal, and
/// no separate notion of a withdrawal: taking an answer back writes `skipped` over
/// it like any other answer, and the fold reads the rows again.
public struct VenueOutcomeContext: Equatable, Sendable {

    /// What is being reported now.
    public let reported: VenueAskOutcome

    /// Which surface it came from.
    public let source: VenueOutcomeSource

    /// What this row already holds, if anything.
    public let existing: VenueAskOutcome?

    /// Which surface that existing answer came from.
    public let existingSource: VenueOutcomeSource?

    public init(
        reported: VenueAskOutcome,
        source: VenueOutcomeSource,
        existing: VenueAskOutcome?,
        existingSource: VenueOutcomeSource?
    ) {
        self.reported = reported
        self.source = source
        self.existing = existing
        self.existingSource = existingSource
    }
}
