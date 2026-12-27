//
//  MeetMark.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP31 Part 5, as revised by GOAL_LOOP29 decision D3. Want to meet, private and one
//  sided. There is no reveal, so there is no concealed window either: the window only ever
//  existed to delay a telling that no longer happens.
//

import Foundation
/// Whether a marked member is still named, no longer named, or no longer there.
///
/// GOAL_LOOP34 D1.M15, from Q17. gl29.html draws these as two different rows and two different
/// dialogs, and its own note says why: "one Remove is recoverable while the other is not: the
/// state that decides whether a destructive action can be undone was carried by nothing a member
/// glances at". A member who went anonymous can be marked again if they are ever named again; an
/// account that is gone cannot.
///
/// THE SERVER ALWAYS KNEW. A departed member has no user row and an anonymous one has a row with
/// no name, and the response had no field to say which. This is that field.
///
/// It says nothing about the OTHER member's mark, so RULE V is untouched.
public enum MeetMarkedMemberStatus: String, Codable, CaseIterable, Sendable {

    /// They are there and they have a name.
    case named

    /// Their account is there and carries no name any more.
    case anonymous

    /// There is no account any more.
    case departed
}
