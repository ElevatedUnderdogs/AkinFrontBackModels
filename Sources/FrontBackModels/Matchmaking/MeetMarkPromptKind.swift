//
//  MeetMark.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP31 Part 5, as revised by GOAL_LOOP29 decision D3. Want to meet, private and one
//  sided. There is no reveal, so there is no concealed window either: the window only ever
//  existed to delay a telling that no longer happens.
//

import Foundation
/// Whether a mark was placed from the other member's QUESTION or from their ANSWER.
///
/// GOAL_LOOP34 D1.M1, from Q16. gl29.html's want to meet list writes "On their question: ..." or
/// "On their answer: ...", and its own note calls that line "the only thing on the row that
/// explains why the row exists". The two readings are not interchangeable: a question is what
/// they asked everybody, an answer is what they said to one.
public enum MeetMarkPromptKind: String, Codable, CaseIterable, Hashable, Sendable {

    /// The member was reading the other member's question.
    case question

    /// The member was reading the other member's answer.
    case answer
}
