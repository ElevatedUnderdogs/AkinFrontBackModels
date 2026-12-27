//
//  ContextCatalog.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP31 items 2.1 and 2.7. The global context catalog, and a member's own derived list.
//

import Foundation

/// How a context name is folded for comparison, in the ONE place both sides import.
///
/// Decision `D1` makes contexts a global catalog, and operator note 13 makes their names case
/// insensitive, so "bouldering" and "Bouldering" are one context. The rule for deciding that has
/// to live somewhere both the server, which enforces uniqueness, and the client, which offers the
/// existing context while the member is still typing, can read. Two implementations of one fold is
/// two contexts named Bouldering the first time they disagree.
public enum ContextName {

    /// The longest name a context may carry, in characters.
    ///
    /// Stated here rather than in the sheet that enforces it, so the server's refusal and the
    /// client's character counter cannot disagree about where the ceiling is.
    public static let maximumLength: Int = 32

    /// The display name, trimmed and with internal whitespace collapsed, but NOT case folded.
    ///
    /// This is what gets stored and shown. The first spelling anybody created is the one the
    /// catalog keeps: taking the newest spelling instead would rename a context under everybody
    /// already in it, every time somebody new joined it.
    ///
    /// - Parameter raw: whatever the member typed.
    /// - Returns: the spelling to store.
    public static func displayName(_ raw: String) -> String {
        NormalisedName.display(raw)
    }

    /// The key uniqueness is enforced on.
    ///
    /// Three steps, in this order, matching `design-coverage/specs/ContextCreateSheet.md`:
    ///
    /// 1. Trim leading and trailing whitespace, and collapse any run of internal whitespace to
    ///    one space, so "  bouldering " and "bouldering" and "boulder  ing" are not three keys
    ///    where the member meant one or two.
    /// 2. Case fold, for COMPARISON only.
    /// 3. Compare.
    ///
    /// The fold itself is ``NormalisedName/key(_:)``, which contexts share with questionnaire
    /// titles, and which records why it must stay locale independent.
    ///
    /// - Parameter raw: whatever the member typed.
    /// - Returns: the normalised key.
    public static func normalisedKey(_ raw: String) -> String {
        NormalisedName.key(raw)
    }

    /// Whether two names are the same context.
    ///
    /// - Parameters:
    ///   - one: a name.
    ///   - other: another name.
    /// - Returns: `true` when they normalise to the same key.
    public static func isSameContext(_ one: String, _ other: String) -> Bool {
        NormalisedName.isSame(one, other)
    }

    /// The spelling to STORE and SHOW for a context: sentence case.
    ///
    /// Build 27, B27-01: "force all contexts to be left camel case or whichever it is that a word
    /// starts with a capital and the rest is lowercase". So "ROCK CLIMBING", "rock climbing" and
    /// "Rock Climbing" all store and show as "Rock climbing".
    ///
    /// SENTENCE CASE, NOT TITLE CASE. Only the first character of the whole name is raised; every
    /// other character is lowered. Capitalising each word would turn "Board games" into "Board
    /// Games" and "rock climbing" into "Rock Climbing", which is a different rule from the one
    /// asked for and would also mangle a name whose second word is deliberately lower, such as
    /// "Dungeons and dragons".
    ///
    /// IT REPLACES ``displayName(_:)`` AS THE STORED SPELLING, and it does not change
    /// ``normalisedKey(_:)``. Uniqueness is still enforced on the case folded key, so applying
    /// this to an existing catalog can never split one context into two; it can only reveal that
    /// two rows were already sharing one key, which is what the server migration reports.
    ///
    /// THE FOLD IS LOCALE INDEPENDENT, for the reason ``NormalisedName`` gives: `uppercased()` and
    /// `lowercased()` with no locale are Unicode's own mappings, so a Turkish device and an
    /// English one agree about ISTANBUL. A locale aware fold would store two spellings of one
    /// context depending on who typed it.
    ///
    /// - Parameter raw: whatever the member typed.
    /// - Returns: the sentence cased spelling to store and show.
    public static func sentenceCasedContextName(_ raw: String) -> String {
        let name = displayName(raw)
        guard let first = name.first else { return name }
        return String(first).uppercased() + name.dropFirst().lowercased()
    }

    /// Whether a typed name is long enough and short enough to be a context.
    ///
    /// - Parameter raw: whatever the member typed.
    /// - Returns: `true` when the normalised display name is between one and
    ///   ``maximumLength`` characters.
    public static func isAcceptableLength(_ raw: String) -> Bool {
        let name = displayName(raw)
        return name.isEmpty == false && name.count <= maximumLength
    }
}
