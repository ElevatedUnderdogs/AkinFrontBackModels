import Foundation
import StrongContractClient

// MARK: - Adding a question to a questionnaire, build 27

/// The endpoint that adds a question to one of the caller's questionnaires.
public typealias AddQuestionToQuestionnaireRequest =
    Request<AddQuestionToQuestionnairePayload, AddQuestionToQuestionnaireResult>

extension AddQuestionToQuestionnaireRequest {

    /// Adds anybody's question to a questionnaire the caller created.
    public static var addQuestionToQuestionnaire: Self {
        .init(method: .post)
    }
}
