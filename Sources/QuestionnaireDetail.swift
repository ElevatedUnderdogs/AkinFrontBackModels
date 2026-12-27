import Foundation

public struct QuestionnaireDetail: Codable, Hashable, Sendable {
    public let questionnaireId: UUID
    public let title: String
    /// Null when the author is not disclosed to this reader (swath N3 item 6.5).
    ///
    /// Optional on purpose. Two of these three types are served only to the creator, where the
    /// value is always present, and it would be easy to argue they do not need it. They do: the
    /// grep in item 6.5 exists because "this endpoint is creator only" is a fact about today's
    /// route table, and the type is what keeps it true after somebody adds tomorrow's.
    public let creatorId: UUID?
    public let authorVisibility: String
    public let questionIds: [UUID]
    /// The same questions, with their text. `questionIds` stays for callers that
    /// only need the order.
    public let questions: [QuestionSummary]
    /// The working behind the importance figure. Empty when nothing is rated.
    public let importanceBreakdown: [QuestionImportance]
    public let creatorName: String?

    /// The author's picture, when they have one and this reader may be told who they are.
    ///
    /// Build 27, B27-13, tester: "Why isn't the profile picture showing?" IT WAS NOT SENT. The
    /// client's author chip draws a picture when the payload carries one and falls back to
    /// initials when it does not, and this payload carried a name and an identifier only, so
    /// every questionnaire detail screen drew initials. The chip was correct throughout.
    ///
    /// This field lived on 142.93.0 and 142.93.1 and was dropped from 142.94.0 onward. It is
    /// restored here as an optional with a nil default so every existing construction site
    /// keeps compiling, and a client that predates it ignores an unknown key.
    ///
    /// NIL WHERE `creatorName` IS NIL, which is the rule `QuestionnaireRowSummary.creatorImageURL`
    /// states in full: a picture names somebody as surely as a name does, so a payload that has
    /// declined to identify the author has nowhere to put one.
    public let creatorImageUrl: String?

    public let respondentCount: Int
    public let completionCount: Int
    /// Null when unrated. Paired with `isRated` so absence is explicit rather than inferred.
    public let derivedImportance: Double?
    public let isRated: Bool

    public init(
        questionnaireId: UUID,
        title: String,
        creatorId: UUID?,
        authorVisibility: String,
        questionIds: [UUID],
        questions: [QuestionSummary],
        importanceBreakdown: [QuestionImportance],
        creatorName: String?,
        creatorImageUrl: String? = nil,
        respondentCount: Int,
        completionCount: Int,
        derivedImportance: Double?,
        isRated: Bool
    ) {
        self.questionnaireId = questionnaireId
        self.title = title
        self.creatorId = creatorId
        self.authorVisibility = authorVisibility
        self.questionIds = questionIds
        self.questions = questions
        self.importanceBreakdown = importanceBreakdown
        self.creatorName = creatorName
        self.creatorImageUrl = creatorImageUrl
        self.respondentCount = respondentCount
        self.completionCount = completionCount
        self.derivedImportance = derivedImportance
        self.isRated = isRated
    }
}
