//
//  ContextCatalog.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP31 items 2.1 and 2.7. The global context catalog, and a member's own derived list.
//

import Foundation
/// One entry in the global context catalog.
///
/// `D1`: a global catalog, deduplicated on creation and ordered by popularity. The member count is
/// the popularity, and it is the catalog's own fact rather than the member's: it says how many
/// people are in the context, which is what makes one worth joining.
///
/// The normalised key travels WITH the entry rather than being recomputed by each reader. Two
/// reasons. A reader that recomputes it is a second implementation of the fold, which is what
/// ``ContextName`` exists to prevent, and a client holding the catalog can offer an existing
/// context while the member is still typing without having to fold anything itself.
public struct ContextCatalogEntry: Codable, Hashable, Sendable, Identifiable {

    /// The context's identifier.
    public let id: UUID

    /// The spelling to show, which is the first spelling anybody created.
    public let displayName: String

    /// The key uniqueness is enforced on.
    ///
    /// See ``ContextName/normalisedKey(_:)``.
    public let normalisedKey: String

    /// How many members are in this context.
    public let memberCount: Int

    /// Whether the context was created by a member rather than shipped with the app.
    ///
    /// Carried because it decides the chip's colour: `D5`'s compliance posture is that the app
    /// ships with no company created romance context, so a member created one has to be
    /// distinguishable from a built in one without the client guessing from the name.
    public let isMemberCreated: Bool

    /// Memberwise, computing the key so a caller cannot pass one that disagrees with the name.
    ///
    /// - Parameters:
    ///   - id: the context's identifier.
    ///   - displayName: whatever spelling the catalog holds.
    ///   - memberCount: how many members are in it.
    ///   - isMemberCreated: whether a member created it.
    public init(id: UUID, displayName: String, memberCount: Int, isMemberCreated: Bool) {
        self.id = id
        self.displayName = ContextName.displayName(displayName)
        self.normalisedKey = ContextName.normalisedKey(displayName)
        self.memberCount = memberCount
        self.isMemberCreated = isMemberCreated
    }
}
