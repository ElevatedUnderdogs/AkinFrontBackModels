
public typealias SetQuestionnaireContextParticipationRequest =
    Request<SetQuestionnaireContextPayload, QuestionnaireContextParticipation>

extension SetQuestionnaireContextParticipationRequest {

    /// Turns one questionnaire's answers on or off inside one context. Lossless:
    /// the answers stay and re-enabling puts them straight back.
    public static var setQuestionnaireContextParticipation: Self {
        .init(method: .post)
    }
}
