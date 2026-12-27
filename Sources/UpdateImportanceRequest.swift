import Foundation
import StrongContractClient

public typealias UpdateImportanceRequest = Request<ImportancesUpdate, StandardPostResponse>
extension UpdateImportanceRequest {
    /// This Request is provided so that users can rate the importance of a question. A user can
    /// answer each question
    /// twice, once to convey how they would answer and once to say how their ideal match
    /// would answer.
    /// Some questions are more important than others. For example, "what is your favorite ice cream
    /// flavor?"
    /// might be less important for matchmaking than "What is your moral philosophy?" for one user
    /// and the inverse for
    /// another. And so you may rate the importance of one as `Question.Importance` as `.very`
    /// important whereas another
    /// might be rated as `.trivial`.
    public static var updateImportance: Self {
        .init(method: .put)
    }
}
