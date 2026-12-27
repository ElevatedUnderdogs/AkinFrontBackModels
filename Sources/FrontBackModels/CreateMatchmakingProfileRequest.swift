import Foundation
import StrongContractClient

public typealias CreateMatchmakingProfileRequest = Request<CreateMatchmakingProfilePayload, MatchmakingProfileSummary>
extension CreateMatchmakingProfileRequest {
    public static var createMatchmakingProfile: Self { .init(method: .post) }
}
