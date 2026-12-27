import Foundation

/// Another member's profile as the caller may see it. Counts only, never the content itself.
public struct MemberProfile: Codable, Hashable, Sendable, Identifiable {
    public let id: UUID
    public let displayName: String
    public let profileImageURL: String?
    public let attributedQuestionCount: Int
    public let attributedResponseCount: Int
    public let attributedQuestionnaireCount: Int

    public init(
        id: UUID,
        displayName: String,
        profileImageURL: String?,
        attributedQuestionCount: Int,
        attributedResponseCount: Int,
        attributedQuestionnaireCount: Int
    ) {
        self.id = id
        self.displayName = displayName
        self.profileImageURL = profileImageURL
        self.attributedQuestionCount = attributedQuestionCount
        self.attributedResponseCount = attributedResponseCount
        self.attributedQuestionnaireCount = attributedQuestionnaireCount
    }
}
