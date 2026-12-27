import Foundation

/// Names one of the caller's matchmaking profiles.
public struct MatchmakingProfileIdPayload: Codable, Hashable, Sendable {
    public let profileId: UUID

    public init(profileId: UUID) {
        self.profileId = profileId
    }
}
