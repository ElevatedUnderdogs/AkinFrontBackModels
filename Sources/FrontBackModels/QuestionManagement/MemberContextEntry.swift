//
//  ContextCatalog.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP31 items 2.1 and 2.7. The global context catalog, and a member's own derived list.
//

import Foundation
/// One row of a member's OWN context list.
///
/// `D6`: the list is DERIVED, never curated. A context is on it because the member answered a
/// question in that context, and it leaves when those answers do. ``answeredQuestionCount`` is
/// therefore not decoration: it is the reason the row exists, and a row carrying zero is a row
/// that should not have been sent.
///
/// Note 10 asks every row to carry BOTH numbers. One without the other leaves the member guessing
/// which fact the row is about: the member count alone makes the list read as a directory of
/// places, and the answer count alone makes it read as a log of their own activity.
public struct MemberContextEntry: Codable, Hashable, Sendable, Identifiable {

    /// The context's identifier.
    public let id: UUID

    /// The spelling to show.
    public let displayName: String

    /// The key uniqueness is enforced on.
    public let normalisedKey: String

    /// How many members are in this context.
    public let memberCount: Int

    /// How many questions THIS member has made at least one response selection in, in it.
    ///
    /// Build 27, B27-06, in Scott's own words: "<question count for which this user made at least
    /// one response selection for in the given context> questions you've answered in this
    /// context". So it counts QUESTIONS, not selections: a member who picked three options on one
    /// question has answered one question, and both server paths that build this row fold the
    /// choices into a set of question identifiers before counting them.
    ///
    /// RENAMED FROM `yourAnsweredQuestionCount` IN THIS BUILD, and the rename is the point. The
    /// old name existed to tell two counts apart while the row carried both; B27-06 replaces the
    /// row's whole line with this one count, so the member count no longer sits beside it and the
    /// possessive distinguishes nothing. Changing the property changes the wire key, which is why
    /// server and client move together or neither compiles.
    public let answeredQuestionCount: Int

    /// Whether the member participates in it.
    ///
    /// `D2`: off means they are not discoverable in it,
    /// not matched in it, and its questionnaires leave their feed.
    public let isParticipating: Bool

    /// Whether a member created it, which decides the chip's colour.
    public let isMemberCreated: Bool

    /// Memberwise, computing the key from the display name.
    ///
    /// - Parameters:
    ///   - id: the context's identifier.
    ///   - displayName: whatever spelling the catalog holds.
    ///   - memberCount: how many members are in it.
    ///   - answeredQuestionCount: how many questions this member answered in it.
    ///   - isParticipating: whether the member participates.
    ///   - isMemberCreated: whether a member created it.
    public init(
        id: UUID,
        displayName: String,
        memberCount: Int,
        answeredQuestionCount: Int,
        isParticipating: Bool,
        isMemberCreated: Bool
    ) {
        self.id = id
        self.displayName = ContextName.displayName(displayName)
        self.normalisedKey = ContextName.normalisedKey(displayName)
        self.memberCount = memberCount
        self.answeredQuestionCount = answeredQuestionCount
        self.isParticipating = isParticipating
        self.isMemberCreated = isMemberCreated
    }

    /// Decodes either spelling of the answered count.
    ///
    /// WHY TWO SPELLINGS. This build renamed the field FROM `yourAnsweredQuestionCount` TO
    /// `answeredQuestionCount` (the property's own comment above says so), and a deployment that
    /// predates the rename still sends the retired key. The synthesized decoder refuses a row
    /// without the new one, so the member sees "The contexts did not arrive" on a request the
    /// server answered 200: that is build 29's B29-05 and build 30's B30-01, the second measured
    /// against PRODUCTION, which still writes the retired key and which this loop may not deploy.
    ///
    /// Accepting both costs one initializer and makes a server and a client of different ages
    /// work together, which is the same contract rule the subscribe rename follows: names change
    /// on both sides, wire keys keep answering to what is already in the field.
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(UUID.self, forKey: .id)
        displayName = try container.decode(String.self, forKey: .displayName)
        normalisedKey = try container.decode(String.self, forKey: .normalisedKey)
        memberCount = try container.decode(Int.self, forKey: .memberCount)
        isParticipating = try container.decode(Bool.self, forKey: .isParticipating)
        isMemberCreated = try container.decode(Bool.self, forKey: .isMemberCreated)
        if let count = try container.decodeIfPresent(
            Int.self, forKey: .answeredQuestionCount
        ) {
            answeredQuestionCount = count
        } else {
            answeredQuestionCount = try container.decode(
                Int.self, forKey: .yourAnsweredQuestionCount
            )
        }
    }

    /// The keys on the wire, including the retired spelling of the answered count.
    ///
    /// Only the NEW key is written, so a row this package encodes is always the current shape;
    /// the old one exists to be read.

    /// Only the current keys are written.
    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(displayName, forKey: .displayName)
        try container.encode(normalisedKey, forKey: .normalisedKey)
        try container.encode(memberCount, forKey: .memberCount)
        try container.encode(answeredQuestionCount, forKey: .answeredQuestionCount)
        try container.encode(isParticipating, forKey: .isParticipating)
        try container.encode(isMemberCreated, forKey: .isMemberCreated)
    }

    /// A count with a thousands separator, which is what the comp draws.
    ///
    /// `ContextListView.html` writes "10,240 members". The first version of this wrote "10240",
    /// and RULE D says the comp wins. The separator is the device's own, so a member whose region
    /// groups with a space or a point sees their own convention rather than an American one.
    ///
    /// NOTE ON A COMP TO COMP DISAGREEMENT. `ContextSearchView.html` writes the same number as
    /// "10240", without the separator. Two comps disagree about one string, and the row's own comp
    /// is the one followed, because the row is what this line belongs to. Recorded here rather
    /// than resolved silently.
    ///
    /// - Parameter count: a number of members or answers.
    /// - Returns: the number, grouped.
    static func grouped(_ count: Int) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        return formatter.string(from: NSNumber(value: count)) ?? "\(count)"
    }

    /// The row's second line, assembled once so three platforms cannot write it three ways.
    ///
    /// "412 members, 8 of your answers", with singular and plural spelled out rather than
    /// suffixed, per `design-coverage/specs/ContextListView.md`.
    ///
    /// THE TWO NUMBERS AND NOTHING ELSE. The off clause is NOT here, and the first version of this
    /// property had it: it appended "<Name> is off. You are not in <Name>." whenever
    /// `isParticipating` was false. That made the clause a property of the MODEL, and the clause is
    /// a property of one ROW TREATMENT on one screen, which is where ``offClause`` now lives and
    /// where `ContextListView` appends it. Two things went wrong while it was here, both reported
    /// by a reviewer reading the comps rather than the code:
    ///
    /// 1. In the all off state every row repeated it, so a member with three contexts off read six
    ///    sentences saying the same thing and then a card saying it a seventh time.
    ///    `ContextListView.html` section `data-state="all-off"` draws three rows whose second lines
    ///    are the two numbers alone, and carries the single card.
    /// 2. It leaked onto `ContextSearchView`'s "Yours" rows, whose comp shows only the two numbers,
    ///    because that screen draws this same property.
    ///
    /// A reader who only ever needs the full line for one row, which is the single off context
    /// case, composes it from this and ``offClause``.
    public var secondLine: String {
        let members = memberCount == 1 ? "1 member" : "\(Self.grouped(memberCount)) members"
        return "\(members), \(Self.yourAnswersLine(answeredQuestionCount))"
    }

    /// How many questions the member has answered, as the row and the questions screen both say it.
    ///
    /// Shared between the two rather than written twice, because the caption under the context's
    /// own questions screen is the same clause as the second half of this row's second line, and
    /// two implementations of one string is how "8 of your answers" becomes "8 answers" on one
    /// screen. Singular and plural spelled out rather than suffixed, per
    /// `design-coverage/specs/ContextListView.md`.
    ///
    /// - Parameter count: how many questions the member answered.
    /// - Returns: "8 of your answers", or "1 of your answers".
    public static func yourAnswersLine(_ count: Int) -> String {
        count == 1 ? "1 of your answers" : "\(grouped(count)) of your answers"
    }

    /// The clause a row adds when THIS context is off and the others are not.
    ///
    /// Decision `D9` rule 5, in `docs/goal-loop-30-evidence/DECISIONS_V2.md`. The clause names the
    /// context that is off and says nothing about the others, because nothing about the others
    /// changed. Empty while the member is participating,
    /// so a caller cannot show it for a context that is on.
    ///
    /// THE NAME IS REPEATED, and that is the comp rather than an oversight.
    /// `annotation-site/public/comps/ContextListView.html` draws "188 members, 4 of your answers.
    /// Board games is off. You are not in Board games." RULE D: where the built screen and the comp
    /// disagree, the comp wins. "You are not in it" reads cheaper and leaves "it" to be resolved
    /// from a sentence away, which is the vagueness copy rule 4 is about.
    ///
    /// WHO DECIDES WHETHER TO SHOW IT. The row, not this type, and that is the whole reason it is
    /// separate: the clause is suppressed in the all off state, and an entry cannot know whether
    /// every OTHER entry is off.
    public var offClause: String {
        guard isParticipating == false else { return "" }
        return "\(displayName) is off. You are not in \(displayName)."
    }
}
// `public` ON THE MEMBER AND NOT ON THE EXTENSION. A public extension makes every member
// public by default, including any added later by somebody who did not mean to widen the
// package's surface. Spelling it on the one function keeps the decision at the declaration.

/// The order a member's context list is drawn in.
///
/// Sorted here rather than in each client, because the spec's tie breaks are what make the order
/// the same between launches, and an unstable list is one a member cannot learn.
extension Array where Element == MemberContextEntry {

    /// Descending by the member's own answer count, then by member count, then alphabetically.
    ///
    /// The member's own count first, so the context they have put the most into is at the top.
    /// The two tie breaks exist so that two rows with equal counts do not swap places between
    /// launches, which is what a sort with no total order does.
    public func inContextListOrder() -> [MemberContextEntry] {
        sorted { left, right in
            if left.answeredQuestionCount != right.answeredQuestionCount {
                return left.answeredQuestionCount > right.answeredQuestionCount
            }
            if left.memberCount != right.memberCount {
                return left.memberCount > right.memberCount
            }
            return left.normalisedKey < right.normalisedKey
        }
    }
}
