
public typealias SubscribeToMemberRequest = Request<MemberIdPayload, StandardPostResponse>
extension SubscribeToMemberRequest {
    public static var subscribeToMember: Self { .init(method: .post) }
}
