import Foundation

/// - Parameters:
///   - profileId: The profile to copy or rename.
///   - name: The name for the copy, or the new name.
public struct MatchmakingProfileNamePayload: Codable, Hashable, Sendable {
    public let profileId: UUID
    public let name: String

    public init(profileId: UUID, name: String) {
        self.profileId = profileId
        self.name = name
    }
}
