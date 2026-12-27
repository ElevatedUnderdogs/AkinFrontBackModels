import Foundation
import StrongContractClient

/// The questions the caller answered inside one context, which is the
/// destination behind a context row and the only route off a context.
public typealias ContextAnsweredQuestionsRequest = Request<UUID, [ContextAnsweredQuestion]>

extension ContextAnsweredQuestionsRequest {

    /// The questions the caller answered in one context, with what they chose. The
    /// screen a member reaches when they want to know why a context is on their list.
    public static var contextAnsweredQuestions: Self {
        .init(method: .post)
    }
}
