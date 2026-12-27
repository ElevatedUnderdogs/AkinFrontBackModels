import Foundation

/// Why a notification was sent.
///
/// The reason travels with the notification rather than being inferred by the client from which
/// fields happen to be populated. A client inferring it will get it wrong the first time a
/// notification arrives for a question added by a member you subscribe to, to a questionnaire
/// you also subscribe to, which is one event and two plausible reasons.
public enum NotificationReason: String, Codable, CaseIterable, Sendable {

    /// A questionnaire you subscribe to gained a question.
    case questionAddedToSubscribedQuestionnaire = "questionAddedToFollowedQuestionnaire"

    /// A member you subscribe to wrote a question.
    case questionAddedBySubscribedMember = "questionAddedByFollowedMember"

    /// A member you subscribe to assembled a questionnaire.
    case questionnaireAddedBySubscribedMember = "questionnaireAddedByFollowedMember"

    /// A member you subscribe to answered something.
    case responseAddedBySubscribedMember = "responseAddedByFollowedMember"

    // THE RAW VALUES ABOVE ARE WRITTEN OUT, AND THEY ARE THE RETIRED FOLLOW SPELLINGS.
    //
    // GOAL_LOOP37 decision D5. The Swift cases were renamed from follow to subscribe; the raw
    // values were not, and this is the one place in the rename where the OLD spelling is still
    // what gets written. A reason travels in both directions: the server encodes it into every
    // push payload and into `SubscribeNotificationPreferences.disabledReasons`, and the shipped
    // App Store app DECODES it. A build that wrote the subscribe spelling would hand that
    // binary a value it has no case for, so its notification preferences screen and its push
    // router would start throwing, and the rows already stored against the old spelling would
    // stop matching as well. Spelled out rather than derived, so a later rename of a case
    // cannot move a value that is already in the field and in the database.
    //
    // `init(from:)` reads the subscribe spelling TOO, so a sender that has already moved is
    // understood. Flipping which spelling is WRITTEN is a separate decision, to be taken when
    // no build in the field still reads the old one.

    /// The subscribe spelling of this case, which ``init(from:)`` also accepts.
    ///
    /// Written out for the same reason the raw values are: a derived spelling is one that
    /// changes silently when a case is renamed.
    public var subscribeSpelling: String {
        switch self {
        case .questionAddedToSubscribedQuestionnaire:
            return "questionAddedToSubscribedQuestionnaire"
        case .questionAddedBySubscribedMember: return "questionAddedBySubscribedMember"
        case .questionnaireAddedBySubscribedMember:
            return "questionnaireAddedBySubscribedMember"
        case .responseAddedBySubscribedMember: return "responseAddedBySubscribedMember"
        }
    }

    /// Decodes either spelling of the reason.
    ///
    /// A value carrying NEITHER still throws, so this is a widened contract rather than a
    /// silent default: a reason this package does not know about must not quietly become one
    /// it does.
    public init(from decoder: any Decoder) throws {
        let raw = try decoder.singleValueContainer().decode(String.self)
        if let reason = NotificationReason(rawValue: raw) {
            self = reason
            return
        }
        if let reason = NotificationReason.allCases.first(where: { $0.subscribeSpelling == raw }) {
            self = reason
            return
        }
        throw DecodingError.dataCorrupted(
            .init(
                codingPath: decoder.codingPath,
                debugDescription: "\(raw) is neither a follow nor a subscribe spelling of a "
                    + "notification reason"
            )
        )
    }

    /// The notification category this reason is delivered under.
    ///
    /// GL34 B5. gl29.html's notification centre draws three things iOS can only draw from a
    /// CATEGORY: the summary line a collapsed stack carries ("8 more questions in this
    /// questionnaire", "11 more responses in this group"), the action that opens the screen
    /// where a member chooses what arrives, and the grouping that puts a run of one kind in one
    /// stack. A push with no category is drawn as a bare alert and stacks under the app's name
    /// with iOS's own wording, which is what the capture of that state showed.
    ///
    /// IN THE CONTRACT because both ends need the same string: the server sets it on the push
    /// and the client registers the category under it, and a mismatch is a notification that
    /// silently loses its summary and its action.
    public var notificationCategoryIdentifier: String {
        switch self {
        // THESE FOUR STRINGS DO NOT MOVE WITH THE RENAME. The shipped App Store app registers
        // its `UNNotificationCategory` objects under them and the server sets them on the push;
        // the doc comment above already says a mismatch is a notification that silently loses
        // its summary and its action, and renaming one end of a pair is how that mismatch
        // happens. GOAL_LOOP37 decision D5 keeps them, as it keeps the route paths.
        case .questionAddedToSubscribedQuestionnaire: return "follow.questionnaire.questions"
        case .questionAddedBySubscribedMember, .questionnaireAddedBySubscribedMember:
            // ONE CATEGORY FOR THE TWO, because iOS summarises a stack with one line and
            // gl29.html's line for this stack names both: "4 more questions and questionnaires
            // in this group". Two categories would draw two stacks and neither line.
            return "follow.member.content"
        case .responseAddedBySubscribedMember: return "follow.member.responses"
        }
    }

    /// The summary a COLLAPSED stack of this kind carries, with `%u` standing for the others.
    ///
    /// gl29.html's own three lines. `%u` is the placeholder `UNNotificationCategory` fills with
    /// the number of notifications the stack is hiding.
    public var notificationSummaryFormat: String {
        switch self {
        case .questionAddedToSubscribedQuestionnaire:
            return "%u more questions in this questionnaire"
        case .questionAddedBySubscribedMember, .questionnaireAddedBySubscribedMember:
            return "%u more questions and questionnaires in this group"
        case .responseAddedBySubscribedMember:
            return "%u more responses in this group"
        }
    }

    /// What the action on one of these notifications is called.
    ///
    /// gl29.html draws it in the notification centre, and it is the one thing a member can do
    /// with a notification about somebody else's content other than open it: decide what arrives
    /// next. It opens `SubscribeNotificationPreferencesView`, which is B4's screen.
    public static let notificationActionTitle = "Choose what arrives"

    /// The identifier that action is delivered back under.
    ///
    /// Unchanged by the GOAL_LOOP37 rename, for the reason given on
    /// ``notificationCategoryIdentifier``: the shipped app registers its action under this
    /// exact string.
    public static let notificationActionIdentifier = "follow.choose-what-arrives"

    /// The thread a notification of this reason joins, which is what iOS stacks by.
    ///
    /// - Parameter subjectID: the question, questionnaire or response the notification is about.
    /// - Returns: the thread identifier.
    public func notificationThreadIdentifier(subjectID: UUID) -> String {
        switch self {
        case .questionAddedToSubscribedQuestionnaire:
            // THE QUESTIONNAIRE'S OWN THREAD, because the summary line names it: a run of
            // questions added to one questionnaire is one stack, and the subject of this reason
            // IS the questionnaire's question, whose questionnaire the payload carries.
            return "\(notificationCategoryIdentifier).\(subjectID.uuidString)"
        case .questionAddedBySubscribedMember, .questionnaireAddedBySubscribedMember,
             .responseAddedBySubscribedMember:
            return notificationCategoryIdentifier
        }
    }

    /// One sentence, addressed to the member, explaining why they are being told.
    ///
    /// Lives in the contract rather than in each client so the three platforms cannot drift into
    /// three different explanations of the same event.
    ///
    /// None of these sentences names the author, and that is deliberate rather than incidental.
    /// GOAL_LOOP13 R21.12 forbids naming a creator whose visibility is anything but
    /// ``AuthorVisibility/attributed``, on every surface including this one. The rule was written
    /// when the enum had four cases; the two that are not `attributed` are now the single
    /// `anonymized` case, which their old raw values decode into. A sentence that names the member
    /// only sometimes is a sentence each caller has to remember to redact. Saying "someone you
    /// subscribe to" in all cases means the redaction cannot be forgotten, because there is nothing
    /// to forget.

    public var explanation: String {
        switch self {
        case .questionAddedToSubscribedQuestionnaire:
            return "A questionnaire you subscribe to has a new question."
        case .questionAddedBySubscribedMember:
            return "Someone you subscribe to wrote a new question."
        case .questionnaireAddedBySubscribedMember:
            return "Someone you subscribe to made a new questionnaire."
        case .responseAddedBySubscribedMember:
            return "Someone you subscribe to added a new response."
        }
    }

    /// The content kind this reason is about.
    ///
    /// Exhaustive and `default`-less, so a fifth reason cannot compile until it says what kind of
    /// content it concerns.
    public var contentKind: AuthoredContentKind {
        switch self {
        case .questionAddedToSubscribedQuestionnaire: return .question
        case .questionAddedBySubscribedMember: return .question
        case .questionnaireAddedBySubscribedMember: return .questionnaire
        case .responseAddedBySubscribedMember: return .response
        }
    }

    /// Whether this reason is news about a person rather than about a set.
    ///
    /// A questionnaire gaining a question is news about the questionnaire and names nobody. The
    /// other three exist only because a particular member acted, which is what makes them subject
    /// to the author visibility rules.
    public var isAboutTheAuthor: Bool {
        switch self {
        case .questionAddedToSubscribedQuestionnaire: return false
        case .questionAddedBySubscribedMember: return true
        case .questionnaireAddedBySubscribedMember: return true
        case .responseAddedBySubscribedMember: return true
        }
    }
}
