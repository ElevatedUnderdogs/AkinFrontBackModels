import Foundation

/// An author id that has already been through the disclosure decision.
///
/// GOAL_LOOP13 R22.3. The redaction rule, that content created under any visibility other than
/// ``AuthorVisibility/attributed`` must never leave the server carrying an author id, was
/// previously enforced by
/// each fan-out site remembering to check. A rule held in place by memory is one that a sixth
/// call site breaks, silently, in the direction nobody notices, because a payload that names
/// someone looks exactly as correct as one that does not.
///
/// This type removes the option. Its only initializer takes the content's visibility alongside
/// the author, and yields nothing for the two hiding states, so a site that forgets to redact
/// cannot construct the value it needs in order to name anybody. `SubscribeNotificationPayload`
/// accepts this rather than a bare `UUID?`, which means the check is not something a caller
/// performs, it is something the type performs on the caller's behalf.
///
/// Not `Codable`, deliberately. It is a gate, not a wire type; what crosses the wire is the
/// `UUID?` it yields.
public struct DisclosedAuthor: Hashable, Sendable {

    /// The id, present only when the author chose to be named.
    public let id: UUID?

    /// Decide, once, whether this author may be named.
    ///
    /// - Parameters:
    ///   - author: who wrote the content.
    ///   - visibility: what they chose.
    public init(author: UUID, visibility: AuthorVisibility) {
        switch visibility {
        case .attributed:
            self.id = author
        case .anonymized:
            self.id = nil
        }
        // Exhaustive and without a `default`, so a third visibility added later cannot inherit
        // "disclose" by accident: it stops the build here and has to say what it means.
    }

    /// The absence of an author, for notifications that are not about a person at all.
    ///
    /// A questionnaire gaining a question is news about the set. It names nobody by
    /// construction, so there is no visibility to consult and nothing to redact.
    public static let none = DisclosedAuthor()

    private init() { self.id = nil }
}
