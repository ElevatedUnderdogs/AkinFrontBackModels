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

    /// What the customer wrote when they chose ``VenueAskOutcome/other``, in
    /// their own words. Nil for every other outcome.
    ///
    /// Optional so a payload from a client that predates the field still decodes,
    /// and so this client still decodes on a server that predates it.
    public let note: String?

    /// The longest note the client offers and the server keeps.
    public static let noteCharacterLimit: Int = 500

    public init(
        greetIdentifier: UUID,
        clientCorrelationIdentifier: String,
        outcome: VenueAskOutcome,
        source: Source,
        note: String? = nil
    ) {
        self.greetIdentifier = greetIdentifier
        self.clientCorrelationIdentifier = clientCorrelationIdentifier
        self.outcome = outcome
        self.source = source
        self.note = note
    }

    /// The note trimmed of surrounding whitespace and cut to
    /// ``noteCharacterLimit``, or nil when nothing is left.
    public var normalizedNote: String? {
        guard let note else { return nil }
        let trimmed = note.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed.isEmpty == false else { return nil }
        return String(trimmed.prefix(Self.noteCharacterLimit))
    }
}
