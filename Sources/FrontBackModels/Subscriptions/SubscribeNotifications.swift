import Foundation

// Swath N2 contracts (item 5.1): subscribing to a questionnaire or a member, and what arrives when
// something you subscribe to gains a question.
//
// Two targets rather than one general "subscription", because they answer different questions.
// Subscribing to a questionnaire says "tell me when THIS SET grows". Subscribing to a member says
// "tell me what THIS PERSON writes, wherever they put it". Collapsing them into one target with a
// nullable id would make every consumer re-derive which kind it is holding, and would let a row
// exist that points at neither.

/// What a member subscribes to.
///
/// Deliberately without a `default`-able "other" case. Item 5.1 requires every switch over this to
/// be exhaustive with no default anywhere, so that adding a third target later fails to compile at
/// each site that must decide what to do, rather than silently falling into a branch written before
/// the third kind existed.
public enum SubscriptionTarget: Codable, Hashable, Sendable {

    /// A specific questionnaire, by id.
    case questionnaire(UUID)
    /// A specific member, by id.
    case member(UUID)

    /// The subscribed thing's id, for storage and comparison.
    ///
    /// Available without unwrapping the case, because callers persisting a row need the id far
    /// more often than they need to branch on which kind it is.
    public var targetID: UUID {
        switch self {
        case .questionnaire(let id): return id
        case .member(let id): return id
        }
    }

    /// A stable string for the column that records which kind of target a row points at.
    ///
    /// Spelled out rather than derived from the case name, so renaming a Swift case cannot silently
    /// orphan every row already written under the old spelling.
    public var kind: String {
        switch self {
        case .questionnaire: return "questionnaire"
        case .member: return "member"
        }
    }
}
