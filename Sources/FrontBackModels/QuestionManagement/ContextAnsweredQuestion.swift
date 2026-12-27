//
//  ContextCatalog.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP31 items 2.1 and 2.7. The global context catalog, and a member's own derived list.
//

import Foundation
/// One question the member has answered in one context, with the selection they made.
///
/// WHAT IT IS FOR. The row of `ContextListView` pushes to the questions the member answered in
/// that context, and `design-coverage/specs/ContextListView.md` makes that destination the whole
/// answer to "how do I get this context off my list": there is no remove control, so the member
/// changes the answers and the row leaves when the last one does. The screen cannot be built
/// without the list, and the list is this.
///
/// IT IS PER CONTEXT AND THE QUESTION IS NOT. `D7`: a question is context independent, and the
/// same question can carry different selections in two contexts. So the context is in the REQUEST
/// and not in this type, and ``selection`` is the selection in the context that was asked about.
///
/// ``selection`` IS OPTIONAL rather than defaulted to an empty string. A member can answer a
/// question in a context and have the option they chose deleted by its author afterwards, and a
/// row that renders an empty second line is indistinguishable from one whose answer is still
/// there. The screen says what is true in each case rather than drawing a blank.
public struct ContextAnsweredQuestion: Codable, Hashable, Sendable, Identifiable {

    /// The question's identifier, which is what the row opens.
    public let id: UUID

    /// The question, as it is written.
    public let text: String

    /// What the member chose in the context that was asked about, when the option is still there.
    public let selection: String?

    /// Memberwise.
    ///
    /// - Parameters:
    ///   - id: the question's identifier.
    ///   - text: the question text.
    ///   - selection: the member's selection in the context asked about.
    public init(id: UUID, text: String, selection: String?) {
        self.id = id
        self.text = text
        self.selection = selection
    }
}
