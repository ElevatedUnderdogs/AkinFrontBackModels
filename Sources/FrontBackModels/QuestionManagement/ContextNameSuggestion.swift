//
//  ContextNameSuggestion.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP31 item 2.13. What the create sheet says about a name that is close to one that
//  already exists, and why it never refuses.
//

import Foundation

/// What the create sheet has noticed about the name being typed.
///
/// FOUR STATES, AND THE ONE THING THEY HAVE IN COMMON: none of them blocks. `D5` is explicit that
/// no refusal is built on what a context is called, and `D1`'s deduplication is a JOIN rather than
/// a rejection. Every case below either offers an existing context or says nothing, and in every
/// case the member can carry on with the name they typed.
///
/// WHY THE DISTINCTION BETWEEN THE LAST TWO MATTERS. "Boulder" against "Bouldering" is a member
/// typing a shorter name for the same thing, and the cost of getting it wrong is a split
/// population: two contexts with nearly the same name, neither able to find the other.
/// "Bouldring" against "Bouldering" is a typo, and the cost of getting it wrong is one member
/// alone in a context nobody else will ever type. They need different sentences because they are
/// different mistakes, and the comp writes them differently.
public enum ContextNameSuggestion: Hashable, Sendable {

    /// Nothing to say. The name is new, or too short to compare.
    case none

    /// The name IS an existing context's name, letter for letter.
    ///
    /// - Parameter existing: the context already there.
    case alreadyExists(ContextCatalogEntry)

    /// The name folds onto an existing context under a DIFFERENT spelling, so creating it is
    /// joining that one and seeing its name rather than the one just typed.
    ///
    /// GOAL_LOOP34 A5.Pg, from gl29.html's `case-collapse`: the comp draws this as its own
    /// state, "You are joining Bouldering" over "This context is already here under that
    /// spelling, so you join the members in it and see their spelling of the name.", where an
    /// exact match says "Bouldering already exists." The two sentences answer different
    /// questions: one tells the member the context is there, the other tells them the name they
    /// are about to see is not the one they typed. The copy for both has been in this file since
    /// GOAL_LOOP31; only the exact case was ever returned.
    ///
    /// - Parameter existing: the context already there.
    case joining(ContextCatalogEntry)

    /// The name is a near duplicate: it is contained in, or contains, an existing name.
    ///
    /// - Parameter existing: the context already there.
    case nearDuplicate(ContextCatalogEntry)

    /// The name looks like a misspelling of an existing one.
    ///
    /// - Parameter existing: the context already there.
    case probableMisspelling(ContextCatalogEntry)

    /// The context this suggestion is about, where there is one.
    public var existing: ContextCatalogEntry? {
        switch self {
        case .none: return nil
        case .alreadyExists(let entry), .joining(let entry), .nearDuplicate(let entry),
             .probableMisspelling(let entry):
            return entry
        }
    }

    /// Whether this suggestion stops the member creating what they typed.
    ///
    /// Always `false`, and it is a property rather than a comment so a future case cannot quietly
    /// become a refusal. Item 2.13: the sheet WARNS and never blocks.
    public var blocksCreation: Bool { false }
}
