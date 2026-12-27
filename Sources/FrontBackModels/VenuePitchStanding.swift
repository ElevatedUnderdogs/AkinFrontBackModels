import Foundation

// MARK: - Where a venue stands

/// One introduction at a venue, reduced to the facts that decide where the venue
/// stands.
///
/// Deliberately not `VenuePitch` itself. The fold below is exhaustively tested over
/// combinations of these fields, which is only enumerable while the type is small,
/// and that property is what caught three of the four regressions the machinery
/// this replaces produced.
public struct VenuePitchStanding: Equatable, Sendable {

    /// What this row currently says, if anything. A withdrawal writes `skipped`
    /// over the row's own answer, so a retracted refusal stops reading
    /// `notReceptive` the moment it is taken back, and needs no separate flag.
    public let outcome: VenueAskOutcome?

    /// Which surface said it.
    public let source: VenueOutcomeSource?

    /// When it was said. Absent while the row carries no answer.
    public let outcomeReportedAt: Date?

    /// When the card was shown. Always present, and the tiebreak when two answers
    /// carry the same reporting instant.
    public let shownAt: Date

    /// When somebody at the venue scanned the code, if they did.
    public let venueScannedAt: Date?

    /// When somebody at the venue generated a code of their own, if they did.
    public let venueJoinedAt: Date?

    public init(
        outcome: VenueAskOutcome?,
        source: VenueOutcomeSource?,
        outcomeReportedAt: Date?,
        shownAt: Date,
        venueScannedAt: Date?,
        venueJoinedAt: Date?
    ) {
        self.outcome = outcome
        self.source = source
        self.outcomeReportedAt = outcomeReportedAt
        self.shownAt = shownAt
        self.venueScannedAt = venueScannedAt
        self.venueJoinedAt = venueJoinedAt
    }

    /// When this row last said anything, for ordering.
    var spokeAt: Date {
        outcomeReportedAt ?? shownAt
    }
}
