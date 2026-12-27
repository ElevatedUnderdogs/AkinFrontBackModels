import Foundation
import StrongContractClient

/// Reading the per context switch.
public typealias QuestionnaireContextParticipationRequest =
    Request<QuestionnaireContextPayload, QuestionnaireContextParticipation>

extension QuestionnaireContextParticipationRequest {

    /// Whether one questionnaire counts toward matching in one context, and the
    /// deciding fact when the context's own switch overrides it.
    public static var questionnaireContextParticipation: Self {
        .init(method: .post)
    }
}
