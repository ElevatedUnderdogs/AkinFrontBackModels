import Foundation
/// One question's answer inside one profile.
///
/// Separate from the member's raw selection rather than replacing it. Item 7.5 requires that no
/// member loses an answer when profiles arrive, so a profile holds its own selections and the
/// member's existing answers become the default profile's, rather than being migrated away.
public struct ProfileSelection: Codable, Hashable, Sendable {
    /// The profile this selection belongs to.
    public let profileId: UUID
    /// The question being answered.
    public let questionId: UUID
    /// The specific response being chosen.
    ///
    /// Carried as well as the question because compatibility is computed per RESPONSE: one
    /// question has several responses and a member picks among them. A selection that named only
    /// its question could be stored and shown but could never be scored, which would make profiles
    /// cosmetic.
    public let responseId: UUID
    /// Whether this answer describes the member or the partner they want.
    public let side: ProfileSelectionSide
    /// The answer, in the same vocabulary the member's raw selections use.
    public let selection: String
    /// How much this profile cares about this question, when it differs from the member's own
    /// rating.
    ///
    /// Optional because most selections in a duplicated profile will not override anything, and an
    /// override that defaults to a number cannot be told apart from one the member chose. Item 7.6
    /// makes duplication the cheapest way to build a profile, so most of these are nil by design.
    public let importance: Double?

    /// Memberwise initializer.
    /// - Parameters:
    ///   - profileId: the profile this belongs to.
    ///   - questionId: the question answered.
    ///   - responseId: the response chosen.
    ///   - side: whether it describes the member or the partner they want.
    ///   - selection: the answer.
    ///   - importance: an override, or nil to use the member's own rating.
    public init(
        profileId: UUID,
        questionId: UUID,
        responseId: UUID,
        side: ProfileSelectionSide,
        selection: String,
        importance: Double? = nil
    ) {
        self.profileId = profileId
        self.questionId = questionId
        self.responseId = responseId
        self.side = side
        self.selection = selection
        self.importance = importance
    }
}
