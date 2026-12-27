
public typealias GetQuestionsRequest = Request<GetQuestionsRequestPayload, [Question]>
extension GetQuestionsRequest {
    /// Gets questions for the matchmaking questionnaire.
    public static var getQuestions: Self {
        .init(method: .post)
    }
}
