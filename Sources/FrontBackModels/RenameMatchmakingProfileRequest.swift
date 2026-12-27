import Foundation
import StrongContractClient

public typealias RenameMatchmakingProfileRequest = Request<MatchmakingProfileNamePayload, StandardPostResponse>
extension RenameMatchmakingProfileRequest {
    public static var renameMatchmakingProfile: Self { .init(method: .put) }
}
