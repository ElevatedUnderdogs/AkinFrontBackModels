import Foundation

/// What the client sends when the customer answers on the card, or later on the
/// rating screen.
public struct VenueOutcomeReport: Codable, Equatable, Sendable {

    /// The greet this introduction belongs to, which scopes who may report it.
    public let greetIdentifier: UUID

    /// The same identifier the eligibility call carried, so a late report on the
    /// rating screen lands on the same row the card created rather than opening a
    /// second one.
    public let clientCorrelationIdentifier: String

    /// What the customer says happened.
    public let outcome: VenueAskOutcome

    /// Where the answer came from. Two surfaces can answer, and the reconciliation
    /// in 5.3 needs to know which one arrived.
    public let source: Source

    public init(
        greetIdentifier: UUID,
        clientCorrelationIdentifier: String,
        outcome: VenueAskOutcome,
        source: Source
    ) {
        self.greetIdentifier = greetIdentifier
        self.clientCorrelationIdentifier = clientCorrelationIdentifier
        self.outcome = outcome
        self.source = source
    }
}
