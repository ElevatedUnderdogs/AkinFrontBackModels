import Foundation

// MARK: - Transparency surface

/// One introduction this user made, and what it actually produced.
///
/// Every field is a fact the server holds. Nothing here is projected, averaged, or
/// filled in when unknown: an introduction whose venue never scanned reports that
/// it never scanned.
public struct VenueIntroductionRecord: Codable, Equatable, Sendable, Identifiable {

    /// The introduction's own identifier, stable across reads.
    public let id: UUID

    /// The venue as the customer would name it.
    public let venueName: String

    /// When the card was shown to this user.
    public let shownAt: Date

    /// What the user reported, or nil when they never answered.
    public let reportedOutcome: VenueAskOutcome?

    /// Whether somebody at the venue actually scanned the code. This is the metric
    /// the whole loop is measured on, so it is the one the user sees.
    public let wasScannedByVenue: Bool

    /// Whether the venue went on to generate a referral code of their own.
    public let venueJoined: Bool

    public init(
        id: UUID,
        venueName: String,
        shownAt: Date,
        reportedOutcome: VenueAskOutcome?,
        wasScannedByVenue: Bool,
        venueJoined: Bool
    ) {
        self.id = id
        self.venueName = venueName
        self.shownAt = shownAt
        self.reportedOutcome = reportedOutcome
        // Recorded as given, not inferred from the join.
        //
        // This used to read `venueJoined ? true : wasScannedByVenue`, in a type
        // whose own doc says nothing here is projected or filled in when unknown,
        // feeding a history screen that tells the customer a scan is somebody at the
        // venue actually pointing a camera at their screen. In the App Clip a join
        // is only reachable after a scan, so the two rarely disagreed, but
        // `POST /venueIntroductionJoin` is unauthenticated and independent of the
        // scan endpoint, so a join with no scan behind it was reachable and reported
        // a camera event that had not happened.
        self.wasScannedByVenue = wasScannedByVenue
        self.venueJoined = venueJoined
    }
}
