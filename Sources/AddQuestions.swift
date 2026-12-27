import Foundation
import StrongContractClient

/// This is intended for non happy path, the wifi or data connection prevented uploading
/// and multiple questions were added.
public typealias AddQuestions = Request<[Question], [Question]>

extension AddQuestions {
    /// Any user can add questions to the shared questionnaire.
    /// This adds a question.
    /// The -Response is of type Question because the question ID is determined by the server side.
    ///
    /// - Parameters:
    ///   - payload: The payload is the newly added question with a placeholder identifier.
    ///   - response: The response is the question with the correct identifier.
    public static var addQuestions: Self {
        .init(method: .post)
    }
}
