import Foundation

public struct AnswerChoice: Codable {
    public let myTheir: Question.Response.Selections.MyTheir

    /// This one is optional, because a user may deselect a choice. This should update the backend
    /// as being nil, or delete the choice. mathematically this is redundant to neutral, but with
    /// neutral, the app saves the explicit communication that the user feels neutral about the
    /// choice, this makes some users feel better (Albert Yu).
    public let choice: Question.Response.Selections.MyTheir.Choice?
    public let responseID: UUID

    /// While this is a bit redundant, it helps with denormalization, saves a query.
    public let questionID: UUID
    public let createdAt: Date
    public let context: Context
    public let compatibilityRule: CompatibilityRule

    public init(
        myTheir: Question.Response.Selections.MyTheir,
        choice: Question.Response.Selections.MyTheir.Choice? = nil,
        responseID: UUID,
        questionID: UUID,
        createdAt: Date,
        context: Context,
        compatibilityRule: CompatibilityRule
    ) {
        self.myTheir = myTheir
        self.choice = choice
        self.responseID = responseID
        self.questionID = questionID
        self.createdAt = createdAt
        self.context = context
        self.compatibilityRule = compatibilityRule
    }
}
