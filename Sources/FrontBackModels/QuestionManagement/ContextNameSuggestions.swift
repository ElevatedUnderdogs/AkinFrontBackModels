//
//  ContextNameSuggestion.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP31 item 2.13. What the create sheet says about a name that is close to one that
//  already exists, and why it never refuses.
//

import Foundation
/// Works out what to say about a name that is close to one that already exists.
///
/// IN THE SHARED PACKAGE rather than in the client, for the reason `ContextName` is: the server
/// enforces the fold and the client offers the match while the member is still typing, and two
/// implementations of "is this the same context" disagree the first time one of them changes.
public enum ContextNameSuggestions {

    /// The shortest typed name worth comparing.
    ///
    /// Below this almost everything looks like a near duplicate of something: "ch" is contained in
    /// "chess", "church" and "chemistry", and a sheet that says so on the second keystroke is a
    /// sheet nobody reads by the fourth.
    public static let minimumLengthToCompare: Int = 4

    /// The largest edit distance that still reads as a misspelling rather than a different word.
    ///
    /// Two, which covers a dropped letter, a doubled letter, a transposition and one wrong letter.
    /// At three, "chess" and "chem" would pair, and they are different things.
    public static let maximumMisspellingDistance: Int = 2

    /// What to say about this name.
    ///
    /// - Parameters:
    ///   - typed: whatever the member has typed so far.
    ///   - catalog: the contexts to compare against.
    /// - Returns: the suggestion, which is `.none` when there is nothing worth saying.
    public static func suggestion(
        for typed: String, in catalog: [ContextCatalogEntry]
    ) -> ContextNameSuggestion {
        let key = ContextName.normalisedKey(typed)
        guard key.isEmpty == false else { return .none }

        // An exact fold first, because it is not a warning at all: it is the deduplication `D1`
        // asks for, and the member is joining rather than creating.
        //
        // TWO ANSWERS, NOT ONE, which is what gl29.html draws. A name typed exactly as the
        // existing one is told the context already exists; a name that only folds onto it after
        // normalisation is told it is JOINING that context, because the name it is about to see
        // is the other spelling rather than the one just typed. Returning the first for both put
        // "Bouldering already exists." in front of a member who typed "bouldering" and never told
        // them whose spelling would win.
        if let exact = catalog.first(where: { $0.normalisedKey == key }) {
            let typedName = typed.trimmingCharacters(in: .whitespacesAndNewlines)
            return typedName == exact.displayName ? .alreadyExists(exact) : .joining(exact)
        }
        guard key.count >= minimumLengthToCompare else { return .none }

        // Containment next. Checked before edit distance because "Boulder" inside "Bouldering" is
        // eight edits away and would never be reached by the distance test, and it is the case
        // that costs a split population.
        let contained = catalog
            .filter { $0.normalisedKey.contains(key) || key.contains($0.normalisedKey) }
            .filter { $0.normalisedKey.count >= minimumLengthToCompare }
            .max { $0.memberCount < $1.memberCount }
        if let contained { return .nearDuplicate(contained) }

        let close = catalog
            .filter { editDistance(key, $0.normalisedKey) <= maximumMisspellingDistance }
            .max { $0.memberCount < $1.memberCount }
        if let close { return .probableMisspelling(close) }

        return .none
    }

    /// Levenshtein distance between two strings.
    ///
    /// Written out rather than taken from a dependency, because it is twenty lines and the two
    /// things that would otherwise supply it, `NSString.compare` with a diacritic option and
    /// `SwiftUI`'s fuzzy matching, answer different questions.
    ///
    /// - Parameters:
    ///   - one: a string.
    ///   - other: another string.
    /// - Returns: how many single character edits turn one into the other.
    public static func editDistance(_ one: String, _ other: String) -> Int {
        let left = Array(one)
        let right = Array(other)
        if left.isEmpty { return right.count }
        if right.isEmpty { return left.count }

        // One row at a time rather than the whole matrix: the distance only ever needs the
        // previous row, and a context name is short enough that this is about readability rather
        // than about memory.
        var previous = Array(0...right.count)
        var current = [Int](repeating: 0, count: right.count + 1)

        for rowIndex in 1...left.count {
            current[0] = rowIndex
            for columnIndex in 1...right.count {
                let substitution = previous[columnIndex - 1] + (left[rowIndex - 1] == right[columnIndex - 1] ? 0 : 1)
                let insertion = current[columnIndex - 1] + 1
                let deletion = previous[columnIndex] + 1
                current[columnIndex] = min(substitution, insertion, deletion)
            }
            swap(&previous, &current)
        }
        return previous[right.count]
    }
}
