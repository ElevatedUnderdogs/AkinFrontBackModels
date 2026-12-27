import Foundation

/// What the client renders when a subscribed thing gains content.
///
/// The identifier properties end `Id`, not `ID`, and that is load bearing rather than a style
/// choice. This app installs `.convertToSnakeCase` and `.convertFromSnakeCase` process wide in
/// `configure.swift`, and Foundation's conversion is not its own inverse when a name ends in an
/// acronym: the encoder writes `question_id` and the decoder reads it back as `questionId`, so a
/// property spelled with the capitalised acronym encodes fine and then fails to decode. Spelling
/// the property the way the round trip lands is the whole fix, and GOAL_LOOP13 R22.1 turns the
/// rule into a check rather than a comment.
public struct SubscribeNotificationPayload: Codable, Hashable, Sendable {

    /// Why this arrived.
    public let reason: NotificationReason

    /// What it is about. Never absent, by construction.
    public let subject: NotificationSubject

    /// The questionnaire involved, when the reason is a subscribed questionnaire.
    public let questionnaireId: UUID?

    /// The question a RESPONSE answers, so a tap on a response notification can land on it.
    ///
    /// GOAL_LOOP31, the slice B adversarial review's finding 2. ``NotificationSubject`` carries a
    /// response's id and its text and nothing about the question it answers, and every client that
    /// reads a response reads it on its question's screen. The router that turns this payload into
    /// a destination recorded the gap in prose and handed it to its implementer, and the
    /// implementer had nowhere to go: there is no route anywhere that resolves a response to its
    /// question, so a member who tapped "someone you subscribe to added a new response" landed
    /// whatever screen was already there. One optional id closes it.
    ///
    /// ADDITIVE AND OPTIONAL, deliberately. A payload written before this field decodes with it
    /// nil, which is what the three reasons that are not about a response send anyway, so no
    /// deployed sender has to change in step with a client that reads it. The memberwise
    /// initializer defaults it for the same reason: the three sites that build a payload about a
    /// question or a questionnaire say nothing about it and mean nothing by the silence.
    ///
    /// NOT A SECOND SPELLING OF THE SUBJECT. For the two question shaped reasons the subject IS
    /// the question, and this field stays nil there rather than repeating it, so a reader cannot
    /// find two ids for one question and have to decide which is authoritative.
    public let questionId: UUID?

    /// The member who wrote it, and ONLY when their visibility permits naming them.
    ///
    /// Optional for two different reasons, and both matter.
    ///
    /// First, not every notification is about an author: a questionnaire you subscribe to
    /// gaining a question is news about the set, so those carry no author at all.
    ///
    /// Second, and this is the reason that changed: GOAL_LOOP13 R21.12 requires that content
    /// created under a non attributed visibility leave the server carrying no author id,
    /// even to a recipient who subscribes to that member. This field previously documented the
    /// opposite for the announced but unattributed case, on the reasoning that a subscriber
    /// already knows who they subscribe to. The loop rejects that reasoning: the subscriber
    /// knowing WHO they subscribe to is not the same as being told THIS item was written by
    /// them, and with a short subscriber list the second fact identifies the author of a
    /// specific piece of content. So `.attributed` is now the only
    /// value that ever populates this field.
    ///
    /// The redaction is enforced on the server before the payload is built, never in the client,
    /// and since R22.3 it is enforced by the type rather than by the caller: this field can only
    /// be populated from a ``DisclosedAuthor``, whose initializer takes the visibility.
    public let authorId: UUID?

    /// Memberwise initializer.
    /// - Parameters:
    ///   - reason: why the notification was sent.
    ///   - subject: the content the notification is about.
    ///   - questionnaireId: the questionnaire involved, when applicable.
    ///   - author: the author, already through the disclosure decision. Build it with
    ///     `DisclosedAuthor(author:visibility:)`, or use `.none` for a notification about a set
    ///     rather than a person.
    ///   - questionId: the question a response answers. Defaulted to nil, because only the
    ///     response reason has one and the other three mean nothing by leaving it out.
    public init(
        reason: NotificationReason,
        subject: NotificationSubject,
        questionnaireId: UUID?,
        author: DisclosedAuthor,
        questionId: UUID? = nil
    ) {
        self.reason = reason
        self.subject = subject
        self.questionnaireId = questionnaireId
        self.authorId = author.id
        self.questionId = questionId
    }
}
