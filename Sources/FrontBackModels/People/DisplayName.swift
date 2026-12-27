//
//  DisplayName.swift
//  AkinFrontBackModels
//

import Foundation

/// How a person's name reads, composed once for both sides.
///
/// Not a stored model. Decides how a member's stored name parts look when read,
/// so server and app sentences name the same person the same way.
public enum DisplayName {

    /// A member's display name, from the parts a `users` row stores.
    ///
    /// Empty and whitespace-only parts are dropped rather than joined, so no surface ever renders a
    /// name with punctuation or a space where a missing part used to be.
    ///
    /// - Parameters:
    ///   - firstName: the given name as stored, which may be empty.
    ///   - lastName: the family name as stored, which may be empty.
    /// - Returns: the name as a reader should see it, possibly empty when both parts are.
    public static func compose(firstName: String?, lastName: String?) -> String {
        [firstName, lastName]
            .compactMap { $0 }
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
            .joined(separator: " ")
    }

    /// How to refer to a member in a sentence, falling back when there is no name to use.
    ///
    /// Sentences such as "<name> has already opened this greet." would start with a
    /// space if the name composed to nothing, so both sides share one fallback.
    ///
    /// - Parameters:
    ///   - firstName: the given name as stored, which may be empty.
    ///   - lastName: the family name as stored, which may be empty.
    ///   - fallback: what to say when both parts are empty. Defaults to the house wording.
    /// - Returns: a name that is safe to interpolate into a sentence.
    public static func forSentence(
        firstName: String?,
        lastName: String?,
        fallback: String = "This person"
    ) -> String {
        let composed = compose(firstName: firstName, lastName: lastName)
        return composed.isEmpty ? fallback : composed
    }
}
