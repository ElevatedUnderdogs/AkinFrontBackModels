import Foundation
import StrongContractClient

public typealias DeleteMatchmakingProfileRequest = Request<MatchmakingProfileIdPayload, StandardPostResponse>
extension DeleteMatchmakingProfileRequest {
    public static var deleteMatchmakingProfile: Self { .init(method: .delete) }
}
