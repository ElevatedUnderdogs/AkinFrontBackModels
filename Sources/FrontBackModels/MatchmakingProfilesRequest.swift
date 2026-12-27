import Foundation
import StrongContractClient

// MARK: - Matchmaking profiles

/// POST because the context id travels in the body.
public typealias MatchmakingProfilesRequest = Request<ContextIdPayload, [MatchmakingProfileSummary]>
extension MatchmakingProfilesRequest {
    public static var matchmakingProfiles: Self { .init(method: .post) }
}
