import Foundation
import StrongContractClient

public typealias ActivateMatchmakingProfileRequest = Request<MatchmakingProfileIdPayload, StandardPostResponse>
extension ActivateMatchmakingProfileRequest {
    public static var activateMatchmakingProfile: Self { .init(method: .put) }
}
