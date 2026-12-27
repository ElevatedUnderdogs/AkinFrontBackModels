import Foundation

/// The kind of authored content a visibility choice is being described for.
///
/// This exists so `AuthorVisibility` can serve questions, responses and questionnaires from one
/// enum. The alternative, three near-copies of the visibility type, is how a fourth content kind
/// later ships with one of the three sets of copy silently stale.
///
/// The noun is spelled out per case rather than derived from the case name, so renaming a Swift
/// case cannot quietly change a sentence shown to a member.
public enum AuthoredContentKind: String, Codable, CaseIterable, Hashable, Sendable {

    /// A question a member wrote.
    case question

    /// A response a member gave.
    case response

    /// A questionnaire a member assembled.
    case questionnaire

    /// The noun as it appears mid sentence, lowercase.
    public var noun: String {
        switch self {
        case .question: return "question"
        case .response: return "response"
        case .questionnaire: return "questionnaire"
        }
    }

    /// The plural noun, for copy that talks about a member's other content.
    public var pluralNoun: String {
        switch self {
        case .question: return "questions"
        case .response: return "responses"
        case .questionnaire: return "questionnaires"
        }
    }
}
