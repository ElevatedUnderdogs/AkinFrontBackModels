import Foundation
import StrongContractClient

/// This is intended for normal behavior, a happy path.
public typealias AddQuestion = Request<Question, Question>

extension AddQuestion {
    /// Any user can add questions to the shared questionnaire.
    /// This adds a question.
    /// The -Response is of type Question because the question ID is determined by the server side.
    ///
    /// - Parameters:
    ///   - payload: The payload is the newly added question with a placeholder identifier.
    ///   - response: The response is the question with the correct identifier.
    public static var addQuestion: Self {
        .init(method: .post)
    }
}
