//
//  MeetMark.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP31 Part 5, as revised by GOAL_LOOP29 decision D3. Want to meet, private and one
//  sided. There is no reveal, so there is no concealed window either: the window only ever
//  existed to delay a telling that no longer happens.
//

import Foundation
/// One member on the caller's own "I want to meet" list.
///
/// WHAT IT CARRIES AND WHY THAT IS ALL. RULE V: a marked row the other member has not marked back
/// and a marked row they have must be indistinguishable, permanently, under decision D3. This type
/// is how that is made true in the API rather than remembered at each call site: every field on it
/// is a fact about the CALLER'S OWN ACT, and there is nowhere to put a fact about the other
/// member's.
///
/// ``markedAt`` is the caller's own mark time, which they performed and already know. It is not the
/// other member's, and there is no field for that one.
public struct MeetMarkedMember: Codable, Hashable, Sendable, Identifiable {

    /// The marked member's identifier, which is what a row taps through to.
    public let id: UUID

    /// Their display name, or nil when they have none on file.
    public let name: String?

    /// When the CALLER marked them.
    public let markedAt: Date

    /// What the caller was reading when they marked them.
    ///
    /// GOAL_LOOP34 D1.M2. Nil for every mark placed before this field existed, and nil for a mark
    /// placed from a screen with no question on it: the row then draws the name and the date, as
    /// it always did.
    public let prompt: MeetMarkPrompt?

    /// Whether they are still named, no longer named, or no longer there.
    ///
    /// GOAL_LOOP34 D1.M15. A server that predates this field sends none, and the row then falls
    /// back to what a client could already work out from the name alone: named when there is a
    /// name, departed when there is not. That fallback is exactly the reading Q17 is about, so it
    /// is written in one place rather than at each call site.
    public let status: MeetMarkedMemberStatus

    /// Memberwise.
    ///
    /// - Parameters:
    ///   - id: the marked member.
    ///   - name: their display name, if any.
    ///   - markedAt: when the caller marked them.
    ///   - prompt: what the caller was reading when they marked, if anything was stored.
    ///   - status: whether they are still named, no longer named, or no longer there. Defaults to
    ///     the same reading the fallback makes.
    public init(
        id: UUID,
        name: String?,
        markedAt: Date,
        prompt: MeetMarkPrompt? = nil,
        status: MeetMarkedMemberStatus? = nil
    ) {
        self.id = id
        self.name = name
        self.markedAt = markedAt
        self.prompt = prompt
        self.status = status ?? Self.status(forName: name)
    }

    /// Decodes a payload with no `prompt` in it, which is what a server that has not shipped
    /// GOAL_LOOP34 returns.
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(UUID.self, forKey: .id)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.markedAt = try container.decode(Date.self, forKey: .markedAt)
        self.prompt = try container.decodeIfPresent(MeetMarkPrompt.self, forKey: .prompt)
        self.status = try container.decodeIfPresent(
            MeetMarkedMemberStatus.self, forKey: .status
        ) ?? Self.status(forName: self.name)
    }

    /// What a client can work out from the name alone, which is what a server with no `status`
    /// field leaves it to work out.
    ///
    /// - Parameter name: the name on the row, if any.
    /// - Returns: named, or departed.
    static func status(forName name: String?) -> MeetMarkedMemberStatus {
        guard let name, name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false
        else { return .departed }
        return .named
    }

}
