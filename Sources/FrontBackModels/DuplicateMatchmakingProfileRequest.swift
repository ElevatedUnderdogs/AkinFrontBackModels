import Foundation
import StrongContractClient

public typealias DuplicateMatchmakingProfileRequest = Request<MatchmakingProfileNamePayload, MatchmakingProfileSummary>
extension DuplicateMatchmakingProfileRequest {
    public static var duplicateMatchmakingProfile: Self { .init(method: .post) }
}
