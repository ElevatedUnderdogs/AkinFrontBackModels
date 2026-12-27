//
//  MeetMark.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP31 Part 5, as revised by GOAL_LOOP29 decision D3. Want to meet, private and one
//  sided. There is no reveal, so there is no concealed window either: the window only ever
//  existed to delay a telling that no longer happens.
//

import Foundation
/// What the member was reading when they placed a mark.
///
/// A FACT ABOUT THE CALLER'S OWN ACT, which is the only kind of fact this feature stores. It says
/// what THEY were looking at when they marked, so it discloses nothing about the other member
/// that the other member did not already publish, and nothing at all about whether the mark was
/// returned. RULE V is untouched: there is still nowhere here to put a difference between a
/// matched mark and an unmatched one.
///
/// The text is carried as well as the id so a row can be drawn without a second request, and
/// because a question can be edited or withdrawn after a mark is placed: the row says what the
/// member saw.
public struct MeetMarkPrompt: Codable, Hashable, Sendable {

    /// Whether this was the member's question or their answer.
    public let kind: MeetMarkPromptKind

    /// The question this came from, which is what the row taps through to.
    public let questionId: UUID

    /// The words themselves, as the member saw them.
    public let text: String

    /// Memberwise.
    ///
    /// - Parameters:
    ///   - kind: question or answer.
    ///   - questionId: the question it came from.
    ///   - text: the words the member saw.
    public init(kind: MeetMarkPromptKind, questionId: UUID, text: String) {
        self.kind = kind
        self.questionId = questionId
        self.text = text
    }
}
