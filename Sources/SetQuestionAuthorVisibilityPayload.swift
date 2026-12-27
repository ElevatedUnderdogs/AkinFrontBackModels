import Foundation

public struct SetQuestionAuthorVisibilityPayload: Codable {

    /// The question whose author line changes.
    public let questionId: UUID

    /// The value the creator is choosing.
    public let authorVisibility: AuthorVisibility

    public init(questionId: UUID, authorVisibility: AuthorVisibility) {
        self.questionId = questionId
        self.authorVisibility = authorVisibility
    }

    /// Rejects an unknown value instead of decoding it into a default.
    ///
    /// A `DecodingError` rather than Vapor's `Abort`, because this package has no Vapor and the
    /// rule belongs to the contract: a client that sends a value outside the known set is wrong on
    /// both sides, not just at the server's door. The accepted set travels in the message.
    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.questionId = try container.decode(UUID.self, forKey: .questionId)
        let raw = try container.decode(String.self, forKey: .authorVisibility)
        do {
            self.authorVisibility = try AuthorVisibility.requireKnown(raw)
        } catch let unknown as AuthorVisibility.UnknownValue {
            throw DecodingError.dataCorruptedError(
                forKey: .authorVisibility, in: container, debugDescription: unknown.description
            )
        }
    }
}
