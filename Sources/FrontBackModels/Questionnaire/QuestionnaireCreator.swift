//
//  QuestionnaireRowSummary.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP31 items 4.1, 4.2 and 4.5. What a questionnaire row carries.
//

import Foundation
/// Who made a questionnaire, as a row is allowed to say it.
///
/// A sum type rather than an optional name, because "made by nobody" is not a state a
/// questionnaire can be in and an optional would let one be represented. The two cases are the two
/// sentences note 33 asks a row to be able to say.
public enum QuestionnaireCreator: Codable, Hashable, Sendable {

    /// The member reading the row made it.
    case you

    /// Another member made it, and their visibility permits naming them.
    case member(id: UUID, name: String)

    /// Another member made it and chose not to be named.
    ///
    /// A separate case rather than `.member` with an empty name, because a row that must not name
    /// anybody and a row whose author's name failed to load are different facts and only one of
    /// them is a defect.
    case anonymous

    /// The row's "made by" line, written once so three platforms cannot write it three ways.
    public var attribution: String {
        switch self {
        case .you: return "Made by you"
        case .member(_, let name): return "Made by \(name)"
        case .anonymous: return "Made anonymously"
        }
    }

    /// Whether a subscribe control may be offered for this creator.
    ///
    /// Item 3.7: the control is ABSENT on an anonymous author, not disabled. A disabled button
    /// tells the reader there is a specific person behind the questionnaire, which is the
    /// disclosure ``DisclosedAuthor`` exists to make impossible.
    public var isSubscribable: Bool {
        switch self {
        case .you, .anonymous: return false
        case .member: return true
        }
    }

    /// The member to subscribe to, when there is one to subscribe to.
    public var subscribableMemberId: UUID? {
        switch self {
        case .member(let id, _): return id
        case .you, .anonymous: return nil
        }
    }
}
