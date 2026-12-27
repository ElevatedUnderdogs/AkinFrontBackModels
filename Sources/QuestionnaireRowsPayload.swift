import Foundation

// MARK: - Questionnaires

/// Which questionnaire rows to list.
public struct QuestionnaireRowsPayload: Codable, Hashable, Equatable, Sendable {

    /// Optional on purpose. The preferences screen lists one context's
    /// questionnaires and the browse screen lists everything, so a nil context
    /// means EVERYTHING rather than nothing: the reading that cannot silently
    /// produce an empty screen.
    public let contextId: UUID?

    public init(contextId: UUID? = nil) {
        self.contextId = contextId
    }
}
