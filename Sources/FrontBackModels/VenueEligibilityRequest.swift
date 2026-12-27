import Foundation

// MARK: - Wire types

/// What the client sends to ask whether the introduction card may be shown.
public struct VenueEligibilityRequest: Codable, Equatable, Sendable {

    /// The greet whose venue is being asked about. The server resolves the venue and
    /// the two participants from this, so the client never names a venue itself.
    /// The greet this introduction belongs to, which scopes who may report it.
    public let greetIdentifier: UUID

    /// Minted on the device when the card is about to be shown, and carried through
    /// every later stage of the funnel.
    /// Ties this join back to the card that produced the code.
    public let clientCorrelationIdentifier: String

    public init(greetIdentifier: UUID, clientCorrelationIdentifier: String) {
        self.greetIdentifier = greetIdentifier
        self.clientCorrelationIdentifier = clientCorrelationIdentifier
    }
}
