
public typealias DeactivateMatchmakingProfileRequest = Request<MatchmakingProfileIdPayload, StandardPostResponse>
extension DeactivateMatchmakingProfileRequest {
    public static var deactivateMatchmakingProfile: Self { .init(method: .put) }
}
