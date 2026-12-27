import Foundation

public struct BrowseQuestionnaire: Codable, Hashable, Sendable, Identifiable {

    public var id: UUID { questionnaireId }
    public let questionnaireId: UUID
    public let title: String
    /// Null when the author is not disclosed to this reader (swath N3 item 6.5).
    ///
    /// Optional on purpose. Two of these three types are served only to the creator, where the
    /// value is always present, and it would be easy to argue they do not need it. They do: the
    /// grep in item 6.5 exists because "this endpoint is creator only" is a fact about today's
    /// route table, and the type is what keeps it true after somebody adds tomorrow's.
    public let creatorId: UUID?
    /// The author's name, present exactly when `creatorId` is.
    ///
    /// Both go through the same disclosure decision, so a payload can never name
    /// someone it declined to identify, or identify someone it declined to name.
    /// Without this the row said "Shown by its author" and showed no author.
    public let creatorName: String?
    public let isRated: Bool
    public let derivedImportance: Double?

    /// How many members have answered at least one of its questions.
    ///
    /// GL34 C2. `HomeQuestionnairesFiltered.html` draws both counts on every row of this feed,
    /// in the same words the preferences screen uses: "<N> answered some · <M> answered all".
    /// This route served neither, so the browse row had nothing to draw and the comp's line was
    /// missing from the app entirely.
    ///
    /// OPTIONAL AND ADDITIVE, so a client reading an older server gets nil and draws no line
    /// rather than a confident zero.
    public let answeredSomeCount: Int?

    /// How many members have answered every one of its questions.
    ///
    /// Always less than or equal to ``answeredSomeCount`` by construction, for the reason
    /// `QuestionnaireRowSummary` gives: answering all of something is a way of answering some.
    public let answeredAllCount: Int?

    public init(
        questionnaireId: UUID,
        title: String,
        creatorId: UUID?,
        creatorName: String?,
        isRated: Bool,
        derivedImportance: Double?,
        answeredSomeCount: Int? = nil,
        answeredAllCount: Int? = nil
    ) {
        self.questionnaireId = questionnaireId
        self.title = title
        self.creatorId = creatorId
        self.creatorName = creatorName
        self.isRated = isRated
        self.derivedImportance = derivedImportance
        self.answeredSomeCount = answeredSomeCount
        self.answeredAllCount = answeredAllCount
    }
}
