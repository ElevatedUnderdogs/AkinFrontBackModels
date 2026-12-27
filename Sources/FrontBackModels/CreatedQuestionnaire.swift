import Foundation

// MARK: - Responses

/// The questionnaire `createQuestionnaire` made.
public struct CreatedQuestionnaire: Codable, Hashable, Sendable, Identifiable {
    public let id: UUID
    public let title: String

    public init(id: UUID, title: String) {
        self.id = id
        self.title = title
    }
}
