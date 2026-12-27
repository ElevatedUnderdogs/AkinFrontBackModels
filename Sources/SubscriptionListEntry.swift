import Foundation

public struct SubscriptionListEntry: Codable, Hashable, Sendable {
    public let target: SubscriptionTarget
    /// What the member subscribes to, as they would name it: a questionnaire's
    /// title, or a member's full name.
    ///
    /// Added after item 8.13 drove the running app: the list rendered three rows
    /// reading "Questionnaire", "Questionnaire" and "Member", so a member could
    /// not tell two of their own subscriptions apart, let alone know what they
    /// were about to mute. The payload had a target and no name for it.
    public let title: String
    public let muted: Bool

    /// The subscribed member's profile picture, when there is one.
    ///
    /// GOAL_LOOP13 R21.16. The row carried a target, a title and a mute state, which is not
    /// enough to recognise a PERSON: two members with similar names render as two lines of text
    /// that a member has to read carefully to tell apart, and the whole point of this screen is
    /// deciding which of them to silence.
    ///
    /// Nil for a questionnaire, which has no face, and nil for a member with no profile image.
    ///
    /// **Spelled `imageUrl`, not `imageURL`, and that is load bearing here specifically.** This is
    /// a body the SERVER encodes, which is the direction where the trailing acronym breaks: the
    /// encoder's `.convertToSnakeCase` writes `image_url`, and the client's
    /// `.convertFromSnakeCase` reads that back as `imageUrl`. A property spelled with the
    /// capitalised acronym would encode fine and then fail to decode, silently, on the client
    /// only. `IdentifierSpellingGuardTests` in the models package now fails the build for the
    /// `...ID` form for this reason.
    public let imageUrl: String?

    /// Whether the member this row points at is gone.
    ///
    /// GOAL_LOOP34 item B3. `FollowingListView.html`'s `member-anonymous-or-left` state draws
    /// that row differently from every other: no bell, because there is nothing left to be told
    /// about, and the caption "Nothing more will arrive" in place of the notification state. The
    /// server has always titled the row "A member who has left"; a client reading the title to
    /// decide how to draw it would be matching on a sentence, which is the thing the title
    /// exists to be rather than a flag.
    ///
    /// Optional rather than defaulted so a server that predates the field still decodes, which
    /// is the same reason `imageUrl` is optional. Absent means present: a row from an older
    /// server is drawn the way it always was.
    public let departed: Bool?

    /// Not every caller has an image to supply, and a questionnaire never does.
    public init(
        target: SubscriptionTarget,
        title: String,
        muted: Bool,
        imageUrl: String? = nil,
        departed: Bool? = nil
    ) {
        self.target = target
        self.title = title
        self.muted = muted
        self.imageUrl = imageUrl
        self.departed = departed
    }
}
