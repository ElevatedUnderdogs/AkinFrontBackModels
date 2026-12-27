
public typealias SetQuestionnaireSubscriptionMutedRequest = Request<
    SetQuestionnaireSubscriptionMutedPayload,
    StandardPostResponse
>
extension SetQuestionnaireSubscriptionMutedRequest {
    public static var setQuestionnaireSubscriptionMuted: Self { .init(method: .put) }
}
