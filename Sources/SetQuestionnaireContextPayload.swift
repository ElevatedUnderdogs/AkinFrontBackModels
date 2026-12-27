import Foundation

/// Setting the per context switch.
public struct SetQuestionnaireContextPayload: Codable, Hashable, Equatable, Sendable {

    public let questionnaireId: UUID
    public let contextId: UUID
    public let isEnabled: Bool

    public init(questionnaireId: UUID, contextId: UUID, isEnabled: Bool) {
        self.questionnaireId = questionnaireId
        self.contextId = contextId
        self.isEnabled = isEnabled
    }
}
