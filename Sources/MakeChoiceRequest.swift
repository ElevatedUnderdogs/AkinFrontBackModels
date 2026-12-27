import Foundation
import StrongContractClient

public typealias MakeChoiceRequest = Request<AnswerChoice, StandardPostResponse>
extension MakeChoiceRequest {
    /// Adds a choice to a question, for both sides of a pairing.
    ///
    /// **Deprecates**:
    /// ```
    /// public static func make(
    ///     my: Question.Response.Selections.MyTheir.Choice?,
    ///     their: Question.Response.Selections.MyTheir.Choice?,
    ///     forResponseID: UUID,
    ///     forQuestionID: UUID,
    ///     forContext: Context
    /// )
    /// ```
    ///
    /// The two sides can differ. For "Do you smoke cigarettes?", somebody who smokes
    /// but wants to quit might answer "Yes" for themselves and "No" for the person
    /// they want to meet.
    public static var makeChoice: Self {
        .init(method: .post)
    }
}
