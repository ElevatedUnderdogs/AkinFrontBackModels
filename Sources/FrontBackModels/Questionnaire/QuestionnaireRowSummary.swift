//
//  QuestionnaireRowSummary.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP31 items 4.1, 4.2 and 4.5. What a questionnaire row carries.
//

import Foundation

/// One questionnaire, as a row shows it.
///
/// Note 33: a row carries THREE facts, not one. Who made it, how many members answered SOME of its
/// questions, and how many answered ALL of them.
///
/// The two counts are two different numbers and both are computed rather than estimated. They
/// answer different questions: "some" is how many people this questionnaire has reached at all,
/// which is its popularity, and "all" is how many finished it, which is how answerable it is. A
/// single number cannot say both, and a questionnaire that eighty people started and two finished
/// is a questionnaire with a problem that one number hides.
public struct QuestionnaireRowSummary: Codable, Hashable, Sendable, Identifiable {

    /// The questionnaire's identifier.
    public let id: UUID

    /// Its title, as its creator spelled it.
    public let title: String

    /// The key uniqueness is enforced on, alongside the creator.
    public let normalisedTitleKey: String

    /// Who made it.
    public let creator: QuestionnaireCreator

    /// How many questions it holds. Needed for the two counts to mean anything: "answered all" of
    /// a questionnaire with no questions is every member.
    public let questionCount: Int

    /// How many members have answered at least one of its questions.
    public let answeredSomeCount: Int

    /// How many members have answered every one of its questions.
    ///
    /// Always less than or equal to ``answeredSomeCount``, by construction: answering all of
    /// something is a way of answering some of it.
    public let answeredAllCount: Int

    /// The creator's picture, when the row is allowed to show one.
    ///
    /// GOAL_LOOP34, Q15, Scott 2026-10-20 10:40 PDT: "this should show the user's picture in the
    /// profile circle". The circle beside the attribution drew the first letter of the name and
    /// nothing else, because a row carried no way to find a picture: the creator case is an id
    /// and a name.
    ///
    /// NIL FOR AN ANONYMOUS CREATOR, and that is the whole reason this is a field on the ROW
    /// rather than on ``QuestionnaireCreator/member(id:name:)``. A picture names somebody as
    /// surely as a name does, so the case that refuses to name them has nowhere to put one and
    /// the server sends nothing here. R21.12's rule, applied to a face.
    ///
    /// OPTIONAL AND ADDITIVE. A server that predates it sends no key and this decodes as nil,
    /// which is what a member with no picture sends anyway, so the letter stays the fallback
    /// rather than becoming an error state.
    public let creatorImageURL: String?

    /// How many of this questionnaire's questions the member READING the row has answered.
    ///
    /// GL34 C1: gl29.html splits the list into three sections, "Yours", "Answered" and "Not
    /// answered yet", and it says a different thing under an off row in each of the last two. The
    /// off row of something answered reads "Your answers are kept and they do not count toward
    /// matching anywhere"; the off row of something never answered reads "You have not answered
    /// this, so there is nothing to withdraw". A row carried the two counts for EVERYBODY and
    /// nothing at all about the one member looking at it, so the client could not tell those two
    /// rows apart and drew the first sentence over both. Telling a member their answers are kept
    /// when they have never answered is a sentence about somebody else.
    ///
    /// NOT A BOOL, because the number is the fact and the bool is one reading of it. A row that
    /// says 3 of 10 can say "answered" today and could say "3 of 10 answered" tomorrow without
    /// another contract move; a row that says `true` has thrown the rest away.
    ///
    /// OPTIONAL AND ADDITIVE. A server that predates it sends no key, this decodes as nil, and
    /// `viewerHasAnswered` is then nil as well, which is how a client distinguishes "has not
    /// answered" from "was not told".
    public let viewerAnsweredCount: Int?

    /// Whether the author has withdrawn it, or nil when the server did not say.
    ///
    /// GL34 C1. gl29.html's preferences screen draws a state it captions "withdrawn by its author
    /// while the member had": the row keeps the title and the author's name, reads "<Name>
    /// withdrew this. Your answers are kept and they no longer count toward matching.", and
    /// carries "Remove from this list" where the switch was. Nothing else a row carries can say
    /// that has happened, and a client cannot infer it: a withdrawn questionnaire still has a
    /// title, an author and two counts.
    ///
    /// NIL IS NOT FALSE, for the reason ``viewerAnsweredCount`` gives: nil is a server that does
    /// not know about withdrawal, and a client that read it as false would draw a switch on a row
    /// whose switch the server refuses to move. A client that has nil draws the row it drew
    /// before, which is the pre-withdrawal behaviour and not a wrong claim.
    ///
    /// OPTIONAL AND ADDITIVE. A server that predates it sends no key and this decodes as nil.
    public let withdrawnByAuthor: Bool?

    /// Whether the member reading the row has answered any of its questions, or nil when the
    /// server did not say.
    ///
    /// Nil and false are DIFFERENT and the distinction is load bearing: nil means an older server
    /// sent no count, and a client that treated it as false would file every row under "Not
    /// answered yet" the moment it talked to one.
    public var viewerHasAnswered: Bool? {
        guard let viewerAnsweredCount else { return nil }
        return viewerAnsweredCount > 0
    }

    /// Memberwise, computing the title key so a caller cannot pass one that disagrees.
    ///
    /// - Parameters:
    ///   - id: the questionnaire's identifier.
    ///   - title: its title.
    ///   - creator: who made it.
    ///   - questionCount: how many questions it holds.
    ///   - answeredSomeCount: members who answered at least one.
    ///   - answeredAllCount: members who answered every one.
    ///   - creatorImageURL: their picture, or nil when there is none or they are not named.
    ///   - viewerAnsweredCount: how many of its questions the reader has answered, or nil when
    ///     the server does not say.
    ///   - withdrawnByAuthor: whether the author has withdrawn it, or nil when the server does
    ///     not say.
    public init(
        id: UUID,
        title: String,
        creator: QuestionnaireCreator,
        questionCount: Int,
        answeredSomeCount: Int,
        answeredAllCount: Int,
        creatorImageURL: String? = nil,
        viewerAnsweredCount: Int? = nil,
        withdrawnByAuthor: Bool? = nil
    ) {
        self.id = id
        self.title = QuestionnaireTitle.displayTitle(title)
        self.normalisedTitleKey = QuestionnaireTitle.normalisedKey(title)
        self.creator = creator
        self.questionCount = questionCount
        self.answeredSomeCount = answeredSomeCount
        self.answeredAllCount = answeredAllCount
        // NEVER FOR AN ANONYMOUS CREATOR, here rather than only at the call site: a second caller
        // that forgets is the leak this type can prevent and a comment cannot.
        if case .anonymous = creator {
            self.creatorImageURL = nil
        } else {
            self.creatorImageURL = creatorImageURL
        }
        self.viewerAnsweredCount = viewerAnsweredCount
        self.withdrawnByAuthor = withdrawnByAuthor
    }

    /// The row's counts line, assembled once.
    ///
    /// Both numbers, labelled by what they mean rather than by the field they came from, because
    /// "80, 2" on a row says nothing at all.
    public var countsLine: String {
        let some = answeredSomeCount == 1 ? "1 member answered some" : "\(answeredSomeCount) answered some"
        let all = answeredAllCount == 1 ? "1 answered all" : "\(answeredAllCount) answered all"
        return "\(some), \(all)"
    }
}
