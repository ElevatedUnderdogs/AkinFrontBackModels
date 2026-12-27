//
//  QuestionnaireRowSummary.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP31 items 4.1, 4.2 and 4.5. What a questionnaire row carries.
//

import Foundation
/// How a questionnaire's title is folded for comparison.
///
/// Note 34: a questionnaire's identity is the PAIR, creator and normalised title. One member may
/// not hold two questionnaires with the same normalised title. Two members each may, and those are
/// two different questionnaires holding different questions, which is why the creator's name is
/// what disambiguates them wherever both appear.
///
/// Shares ``NormalisedName`` with context names, so "Understanding Yourself" and
/// "understanding  yourself" are one title here for exactly the reasons they are one context name
/// there.
public enum QuestionnaireTitle {

    /// The longest title a questionnaire may carry, in characters.
    public static let maximumLength: Int = 64

    /// The spelling to store and show.
    ///
    /// - Parameter raw: whatever the creator typed.
    /// - Returns: the spelling to keep.
    public static func displayTitle(_ raw: String) -> String {
        NormalisedName.display(raw)
    }

    /// The key the database's uniqueness constraint is built on.
    ///
    /// - Parameter raw: whatever the creator typed.
    /// - Returns: the comparison key.
    public static func normalisedKey(_ raw: String) -> String {
        NormalisedName.key(raw)
    }

    /// Whether a title is long enough and short enough to be a questionnaire's.
    ///
    /// - Parameter raw: whatever the creator typed.
    /// - Returns: `true` when the display title is between one and ``maximumLength`` characters.
    public static func isAcceptableLength(_ raw: String) -> Bool {
        let title = displayTitle(raw)
        return title.isEmpty == false && title.count <= maximumLength
    }
}
