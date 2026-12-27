import Foundation

/// The thing a notification is about.
///
/// A sum type rather than four optional fields on the payload. With optionals, a payload naming
/// nothing at all is representable, and every consumer has to re-derive which of the four it is
/// holding by testing which fields happen to be populated. R21.10 requires that an empty subject be
/// unrepresentable, and the way to make a state unrepresentable is to give it no case.
///
/// Every case carries an id and the text to show, because a notification that cannot say what it is
/// about is a notification that reads "new activity", which is the thing this type exists to avoid.
public enum NotificationSubject: Codable, Hashable, Sendable {

    /// A question, and its text.
    case question(id: UUID, text: String)

    /// A response, and its text.
    case response(id: UUID, text: String)

    /// A questionnaire, and its title.
    case questionnaire(id: UUID, title: String)

    /// The subject's id, without unwrapping the case.
    public var id: UUID {
        switch self {
        case .question(let id, _): return id
        case .response(let id, _): return id
        case .questionnaire(let id, _): return id
        }
    }

    /// The text to show for the subject, without unwrapping the case.
    public var text: String {
        switch self {
        case .question(_, let text): return text
        case .response(_, let text): return text
        case .questionnaire(_, let title): return title
        }
    }

    /// Which kind of content this is, so a caller can match it against a reason's `contentKind`.
    public var kind: AuthoredContentKind {
        switch self {
        case .question: return .question
        case .response: return .response
        case .questionnaire: return .questionnaire
        }
    }
}
