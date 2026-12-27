import Foundation

// Swath N4 contracts (item 7.1): a named, activatable set of question selections owned by one
// member inside one context.
//
// The shape comes from the operator's own example: a badminton profile activated to meet a
// badminton partner, without re-answering anything. That is the whole design constraint. A profile
// is a VIEW over answers the member has already given, plus the ones they changed for this
// purpose, so switching profiles must never feel like starting again.

/// One named set of selections, owned by a member, scoped to a context.
public struct MatchmakingProfile: Codable, Hashable, Sendable, Identifiable {
    /// The profile's own identifier.
    ///
    /// Spelled `id` rather than `profileID` because it is the identifier OF this value, and
    /// `Identifiable` gives it a meaning every consumer already knows.
    public let id: UUID
    /// The member who owns it.
    ///
    /// Ends `Id`, not `ID`, and that is load bearing. The server installs
    /// `.convertToSnakeCase` / `.convertFromSnakeCase` process wide, and Foundation's conversion is
    /// not its own inverse when a name ends in an acronym: `ownerID` encodes to `owner_id` and
    /// decodes back as `ownerId`, a different coding key, so the payload cannot be read by a client
    /// using the same coders. This defect has been shipped three times in this expansion already.
    public let ownerId: UUID
    /// The context it applies in. A member matches in one context at a time.
    public let contextId: UUID
    /// What the member calls it. "Badminton", "work", "the one for weekends".
    public let name: String
    /// Whether this is the profile the matcher currently reads for this member and context.
    public let isActive: Bool
    /// When it was created.
    public let createdAt: Date

    /// Memberwise initializer.
    /// - Parameters:
    ///   - id: the profile's identifier.
    ///   - ownerId: the member who owns it.
    ///   - contextId: the context it applies in.
    ///   - name: the member's name for it.
    ///   - isActive: whether the matcher currently reads it.
    ///   - createdAt: when it was created.
    public init(
        id: UUID,
        ownerId: UUID,
        contextId: UUID,
        name: String,
        isActive: Bool,
        createdAt: Date
    ) {
        self.id = id
        self.ownerId = ownerId
        self.contextId = contextId
        self.name = name
        self.isActive = isActive
        self.createdAt = createdAt
    }
}
