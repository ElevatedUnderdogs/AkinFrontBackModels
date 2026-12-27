import Foundation

/// What a questionnaire's responses add up to.
///
/// Two counts rather than one, because "started" and "finished" are different questions about a
/// questionnaire and reporting only the larger of them flatters it.
public struct QuestionnaireStats: Codable, Hashable, Sendable {
    /// How many members answered at least one question in it.
    public let respondentCount: Int

    /// How many members answered every question in it. Never greater than `respondentCount`.
    public let completionCount: Int

    /// The importance the respondents' own ratings imply, per question.
    ///
    /// Derived rather than declared: the author does not set it, and it is keyed by question id so
    /// a question appearing in several questionnaires can carry a different derived importance in
    /// each without its own record changing.
    public let derivedImportance: [UUID: Double]

    /// Memberwise initializer.
    /// - Parameters:
    ///   - respondentCount: members who answered at least one question.
    ///   - completionCount: members who answered every question.
    ///   - derivedImportance: importance implied by respondents' ratings, keyed by question id.
    public init(respondentCount: Int, completionCount: Int, derivedImportance: [UUID: Double]) {
        self.respondentCount = respondentCount
        self.completionCount = completionCount
        self.derivedImportance = derivedImportance
    }
}
