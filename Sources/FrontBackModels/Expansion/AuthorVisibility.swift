import Foundation

// GOAL_LOOP14 item F5. This was a three-case enum: `attributed`,
// `unattributedAnnounced`, `silent`. The middle case is retired.
//
// It was already dead in behaviour before it was retired in type. GOAL_LOOP13
// R21.12 stopped a notification arising from `unattributedAnnounced` content
// from carrying an author id or naming the creator, even to a subscriber who
// had chosen to subscribe to them. That was the last thing separating it from
// `silent`.
// After R21.12 the two values disclose the author to nobody, on any surface,
// and differ only in what the surface CLAIMS: one says a member wrote this, the
// other says nothing. A member was being asked to reason about a distinction
// that changed nothing they could observe.
//
// What replaces it is one switch, "Anonymize me", off by default. The contract,
// the migration mapping for every legacy value, and why an unknown value
// decodes closed rather than open, are in
// `akin/docs/GOAL_LOOP14_AUTHORSHIP_CONTRACT.md`.

/// Whether the author of a piece of content is disclosed.
///
/// Two states, because the member is making one decision: put my name on this, or do not. The
/// display strings live here rather than in each client so the switch reads identically on iOS,
/// on Android, and on the web. A client that writes its own copy is a client that can drift from
/// what the server means by the stored value.
public enum AuthorVisibility: String, Codable, CaseIterable, Hashable, Sendable {

    /// The author is named on the content and can be subscribed to from it. This is the default:
    /// the switch is off, and the ordinary case is that people see who wrote what they are
    /// reading.
    case attributed

    /// The author is not named anywhere, and cannot be subscribed to from this content. No
    /// notification arising from it names them either, which after R21.12 is already true of both
    /// values this case absorbs.
    case anonymized

    // MARK: - Legacy storage

    /// Raw values written before this type became two-state.
    ///
    /// These are not cases. Nothing can select one, store one, or switch over one. They exist so
    /// that a row written by an older build decodes to a defined answer instead of throwing, which
    /// turns a stale row into a slightly stale label rather than a 500.

    /// The plain lookup, without the unknown-value fallback.
    ///
    /// Separated out so ``Legacy/visibility(forStored:)`` can ask "is this a value I recognise?"
    /// without recursing through its own default.
    private init?(knownRawValue rawValue: String) {
        switch rawValue {
        case AuthorVisibility.attributed.rawValue: self = .attributed
        case AuthorVisibility.anonymized.rawValue: self = .anonymized
        case Legacy.silent, Legacy.unattributedAnnounced: self = .anonymized
        default: return nil
        }
    }

    /// Decoding routes every stored value through the documented mapping, so a row written by any
    /// past build decodes rather than throwing.
    public init(from decoder: Decoder) throws {
        let rawValue = try decoder.singleValueContainer().decode(String.self)
        self = Legacy.visibility(forStored: rawValue)
    }

    /// The state the switch is in when a member has expressed no preference.
    ///
    /// Off, meaning ``attributed``. Named rather than left implicit at each call site, so "what is
    /// the default" has exactly one answer to change.
    public static let `default`: AuthorVisibility = .attributed

    // MARK: - The switch

    /// The switch's label. The member is turning anonymity ON, so the label names the thing being
    /// turned on rather than the state being left behind.
    public static let switchLabel: String = "Anonymize me"

    /// Whether the switch is on for this value.
    public var isAnonymized: Bool { self == .anonymized }

    /// The value the switch produces.
    ///
    /// The single conversion from switch state to stored value, so authorship cannot come to mean
    /// two different things depending on which sheet the member used.
    ///
    /// - Parameter isAnonymized: whether the member turned the switch on.
    public static func from(isAnonymized: Bool) -> AuthorVisibility {
        isAnonymized ? .anonymized : .attributed
    }

    /// The explanation shown beside the switch, in the second person because the member is
    /// choosing what happens to them.
    ///
    /// Names both consequences. The first half alone is the sentence the retired middle option
    /// shipped for most of its life, and it was not the whole truth; a control whose consequence is
    /// not stated beside the control is how a member ends up surprised by their own choice.
    ///
    /// - Parameter kind: the content the choice applies to, which supplies the nouns.
    /// - Returns: the sentence to show beneath the switch.
    public static func switchExplanation(for kind: AuthoredContentKind) -> String {
        """
        We will not show you as the creator of this \(kind.noun), and people will not be able to \
        subscribe to you from it to find out when you create other questions and responses.
        """
    }

    /// One sentence describing what other people will see, for each state.
    ///
    /// - Parameter kind: the content the choice applies to, which supplies the noun.
    /// - Returns: the sentence to show beneath the choice.
    public func descriptionForUser(for kind: AuthoredContentKind) -> String {
        switch self {
        case .attributed:
            return "People will see that you wrote this \(kind.noun), and can subscribe to you "
                + "from it."
        case .anonymized:
            return AuthorVisibility.switchExplanation(for: kind)
        }
    }

    /// The short label, kept because call sites outside the switch still read it.
    ///
    /// Deliberately free of any content noun: the same labels read correctly above a question, a
    /// response, or a questionnaire, so there is nothing here to keep in sync.
    public var displayName: String {
        switch self {
        case .attributed: return "Show my name"
        case .anonymized: return AuthorVisibility.switchLabel
        }
    }
}

// MARK: - Validating an inbound value

extension AuthorVisibility {

    /// The visibility for a value that arrived from a CLIENT, refusing anything unknown.
    ///
    /// Deliberately not what `init(from:)` does, and the difference is the whole point.
    ///
    /// Decoding a value read out of the DATABASE has to tolerate the retired raw values, because
    /// rows still hold them and the alternative is a read that fails on history. That decode fails
    /// closed, mapping anything it does not recognise to `anonymized`, so a value nobody can
    /// interpret never resolves to "show this person's name".
    ///
    /// Applying the same tolerance to an inbound REQUEST is a different thing wearing the same
    /// clothes. A client that sends a typo, or an older build that sends a value this release
    /// retired, gets 200 and a member's content silently switched to anonymous. That is not a safe
    /// default; it is the member's setting being changed to something they did not choose, with no
    /// error to notice. Measured before this existed: `PUT .../authorVisibility` with
    /// `"banana"` returned 200 and stored `anonymized`.
    ///
    /// So: history is tolerated on the way out of the database, and refused on the way in from a
    /// client. Failing closed protects a read. It cannot stand in for validating a write.
    ///
    /// - Parameter rawValue: exactly what the client sent.
    /// - Returns: the matching case.
    /// - Throws: ``UnknownValue`` naming what arrived and what is accepted.
    public static func requireKnown(_ rawValue: String) throws -> AuthorVisibility {
        guard let known = AuthorVisibility(rawValue: rawValue) else {
            throw UnknownValue(received: rawValue)
        }
        return known
    }
}
