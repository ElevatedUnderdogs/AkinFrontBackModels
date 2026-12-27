import Foundation

/// - Parameters:
///   - questionnaireId: The questionnaire whose subscription changes.
///   - muted: True to silence it, false to hear it again.
public struct SetQuestionnaireSubscriptionMutedPayload: Codable, Hashable, Sendable {
    public let questionnaireId: UUID
    public let muted: Bool

    public init(questionnaireId: UUID, muted: Bool) {
        self.questionnaireId = questionnaireId
        self.muted = muted
    }
}
