import Foundation

/// Which questionnaire, in which context. Both ids are needed because a
/// questionnaire can be enabled in one context and disabled in another, which is
/// the whole point of the per context switch.
public struct QuestionnaireContextPayload: Codable, Hashable, Equatable, Sendable {

    public let questionnaireId: UUID
    public let contextId: UUID

    public init(questionnaireId: UUID, contextId: UUID) {
        self.questionnaireId = questionnaireId
        self.contextId = contextId
    }
}
