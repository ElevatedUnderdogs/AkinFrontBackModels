import Foundation

/// Asks whether the venue has scanned the code this card is showing.
///
/// Added by `VENUE_ASK_REWRITE_GOAL_LOOP.md` Phase 7, which exists because the
/// answer to "does the card advance on its own when the venue scans" was no. The
/// scan itself was already recorded: `VenueScanHandlers.venueIntroductionScan`
/// writes `venueScannedAt` on the pitch it finds by correlation identifier. What
/// did not exist was any way for the device holding the code to ask.
///
/// Keyed on the correlation identifier rather than the greet, because that is what
/// the scan is joined on and because one greet can carry only one card but the
/// identifier is what makes the join exact.
public struct VenueScanStateRequest: Codable, Equatable, Sendable {

    /// The same identifier the card minted before its eligibility call and encoded
    /// into the scannable link.
    public let clientCorrelationIdentifier: String

    /// The greet the card belongs to, so the server can check the caller is one of
    /// the two people who met rather than anybody holding an identifier.
    public let greetIdentifier: UUID

    public init(clientCorrelationIdentifier: String, greetIdentifier: UUID) {
        self.clientCorrelationIdentifier = clientCorrelationIdentifier
        self.greetIdentifier = greetIdentifier
    }
}
