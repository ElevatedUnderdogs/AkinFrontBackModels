//
//  MeetMark.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP31 Part 5, as revised by GOAL_LOOP29 decision D3. Want to meet, private and one
//  sided. There is no reveal, so there is no concealed window either: the window only ever
//  existed to delay a telling that no longer happens.
//

import Foundation

/// What the server tells a client about a member the caller may have marked.
///
/// RULE V, and it is the single property the whole mechanism rests on. A marked row where the
/// other member has NOT marked back and a marked row where they HAVE must be indistinguishable,
/// in the user interface and in the API response. Decision D3 made that permanent rather than
/// temporary: mutuality is never disclosed, at any point, so there is no later moment at which
/// the two cases are allowed to diverge. This type is what makes it true by construction rather
/// than by every call site remembering: it has nowhere to put the difference.
///
/// WHAT IS DELIBERATELY ABSENT, because an absence has to be documented or somebody adds it back
/// as a convenience:
///
/// - no `isMutual`. It is the probe. Mark, read the field, rescind, and the prober has learned
///   what the other member thinks.
/// - no `markedAt` for the OTHER member's mark. Their timing is their own act, and the caller is
///   not a party to it.
/// - no count of how many members marked you. A count that goes up is a notification with extra
///   steps.
///
/// What a client CAN know is its own mark, because its own mark is its own act. What mutuality
/// does instead is sort: see `MeetMarkController.rankedByMeetMarks` on the server, which is the
/// whole of what a second mark buys and says nothing on any screen.
public struct MeetMarkState: Codable, Hashable, Sendable {

    /// Whether the caller has marked this member.
    ///
    /// The caller's own act, which they already know about: a client that has just tapped the
    /// control needs the server to confirm it landed, and refusing to say would make the control
    /// unable to show its own state.
    public let isMarkedByYou: Bool

    /// Memberwise.
    ///
    /// - Parameter isMarkedByYou: whether the caller has marked this member.
    public init(isMarkedByYou: Bool) {
        self.isMarkedByYou = isMarkedByYou
    }
}
