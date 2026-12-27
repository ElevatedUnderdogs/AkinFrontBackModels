//
//  AutomaticGreetCooldown.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP20 Phase S-C, for
//  docs/GOAL_LOOP20--MAPMATES-TUTORIAL-NAVIGATION-COPY-AND-MEETUP-TRUTH.md.
//
//  When an automatic greet must NOT be created, as one pure function.
//
//  Scott, 2026-09-13: automatic greets need a default cool down and a way to set it manually,
//  because two compatible members standing near each other would otherwise be greeted over and
//  over, which is a hassle. The same reasoning covers every other moment an automatic greet
//  makes no sense, starting with either member already being in one.
//
//  WHY THIS LIVES IN THE SHARED MODELS PACKAGE and not on the server. The same reason
//  `VenueCooldownPolicy` gives in `VenueAwareness.swift`: the client renders the suppression
//  reason, and a client that cannot name the state would have to pattern match on prose. Here the
//  requirement is stronger, because a member is entitled to find out WHY a compatible person
//  nearby produced no introduction (item S-C14), and "parse this sentence" is not an answer.
//
//  WHY IT IS A SEPARATE TYPE from `VenueCooldownPolicy` rather than a case added to it. The two
//  cool different things. One decides whether a venue may be shown a partnership pitch; this one
//  decides whether two members may be introduced. A shared name would invite a future reader to
//  change one and break the other, and their durations have nothing to do with each other.
//
//  WHAT IS DELIBERATELY NOT HERE. The policy is pure: it takes a context and returns a verdict. It
//  performs no queries and reads no clock. Every fact it needs is passed in, so the whole rule set
//  is testable without a database and the same verdict can be computed on the client for an
//  explanation string. The server assembles the context; `S-C4-enforcement.md` names where.
//

import Foundation

// MARK: - Why an automatic greet was not created

/// The named reason an automatic greet was suppressed.
///
/// Named rather than a sentence, which is the one place this type deliberately improves on
/// `VenueCooldownPolicy`. That type's `suppressed(reason: String)` carries prose, so a client that
/// wants to do anything but print it has to match on words. Every case here is a value the client
/// can switch on, and `memberFacingReason` is derived FROM the case rather than being the case.
public enum AutomaticGreetSuppression: Equatable, Hashable, Sendable, Codable {

    /// The pair's cooldown from their last automatic greet has not elapsed.
    /// Carries the moment it does, so a caller can say when rather than only that.
    case pairCooldown(until: Date)

    /// This member has already had as many automatic greets as the cap allows in the window,
    /// from anybody. The crowded room rule.
    ///
    /// `isScanner` because it applies to BOTH members, as of GOAL_LOOP20 Phase S-G. It was checked
    /// on the scanner only, defended by a comment saying the cap protects the member being
    /// interrupted and the scanner is the one being interrupted. An automatic greet interrupts
    /// both: it is created for the pair and `triggerGreetForMultiple` notifies the candidate as
    /// much as the scanner, which is why the candidate is checked for reachability at all. So a
    /// member who had taken their three for the day could still be introduced any number of times
    /// by other people walking past them, which is the crowded room this rule is named for.
    case memberCapReached(isScanner: Bool, count: Int, cap: Int, until: Date)

    /// One of the two is already inside an active greet.
    case alreadyInAGreet(isScanner: Bool)

    /// This pair already has an automatic greet nobody has answered.
    case pendingGreetUnanswered

    /// This pair has already confirmed that they met, and until when that holds.
    ///
    /// GOAL_LOOP20 Phase S-I, row SW-SL-016. It used to carry nothing and report `clearsAt` nil,
    /// which said "somebody has to act" about a rule that is in fact a ninety day timer: `evaluate`
    /// only reaches it while `now` is inside `metCooldown` of the last greet. A member asking why
    /// got "you two have already met" and no date, for a state that does clear on its own.
    case alreadyMet(until: Date?)

    /// One of the two raised their own busy pause and it has not lapsed.
    case busy(isScanner: Bool, until: Date?)

    /// One of the two has the Auto greets switch off.
    ///
    /// `isScanner` distinguishes the two, and the distinction is the whole point of the case:
    /// before this loop the switch was read only for the CANDIDATE, so a member who had turned
    /// Auto greets off could still trigger a scan that created a greet for themselves.
    case automaticGreetsOff(isScanner: Bool)

    /// One of the two has hidden themselves from the nearby list.
    case hiddenFromNearby(isScanner: Bool)

    /// One has blocked the other, in either direction.
    ///
    /// Not a cooldown and never expires on a timer, which is why it carries no date.
    case blocked

    /// The other member cannot receive anything right now: no live socket and no usable push
    /// token, so the introduction would go nowhere.
    case unreachable

    /// One of the two has not verified their email address.
    case unverified(isScanner: Bool)

    /// The other member's profile photo carries a confirmed moderation flag.
    case moderationFlagged

    /// A third member holds a live freeze on the candidate: somebody else already claimed the
    /// next chance to greet them.
    case frozenByAnotherMember(until: Date?)

    /// The current local time falls outside the weekly availability the member saved.
    case outsideStatedAvailability(isScanner: Bool)

    /// There is nowhere to send the two of them.
    case noVenueBetweenThem

    /// Something about the OTHER member stops it, and what that is, is theirs.
    ///
    /// GOAL_LOOP20 Phase S-I, row SEC-004. The member facing surface answers any signed in member
    /// about any member id they can name, and nine of the rules above describe the candidate rather
    /// than the asker: that they are busy until a particular minute, that a moderator confirmed a
    /// flag against them, that somebody else holds a freeze on them. The server still evaluates and
    /// logs the real rule, and the scan still obeys it. This is the answer the asker gets instead.
    case unavailableToYou

    /// Whether the reason is one that clears on its own, and when.
    ///
    /// `nil` means it does not clear on a timer: somebody has to do something. Item S-C13 requires
    /// a skipped greet to say when the pair becomes eligible again, and a rule whose answer is
    /// "never, until a person acts" has to be able to say that rather than invent a date.
    public var clearsAt: Date? {
        switch self {
        case .pairCooldown(let until): return until
        case .alreadyMet(let until): return until
        case .memberCapReached(_, _, _, let until): return until
        case .busy(_, let until): return until
        case .frozenByAnotherMember(let until): return until
        case .alreadyInAGreet,
             .pendingGreetUnanswered,
             .automaticGreetsOff,
             .hiddenFromNearby,
             .blocked,
             .unreachable,
             .unverified,
             .moderationFlagged,
             .outsideStatedAvailability,
             .noVenueBetweenThem,
             .unavailableToYou:
            return nil
        }
    }

    /// A stable identifier for logs, metrics and tests, so a failing test names the rule that
    /// broke rather than a line number.
    ///
    /// Deliberately not derived from the case name by reflection: a rename would silently change
    /// every historical log line's key.
    public var ruleName: String {
        switch self {
        case .pairCooldown: return "pair_cooldown"
        case .memberCapReached: return "member_cap_reached"
        case .alreadyInAGreet: return "already_in_a_greet"
        case .pendingGreetUnanswered: return "pending_greet_unanswered"
        case .alreadyMet: return "already_met"
        case .busy: return "busy"
        case .automaticGreetsOff: return "automatic_greets_off"
        case .hiddenFromNearby: return "hidden_from_nearby"
        case .blocked: return "blocked"
        case .unreachable: return "unreachable"
        case .unverified: return "unverified"
        case .moderationFlagged: return "moderation_flagged"
        case .frozenByAnotherMember: return "frozen_by_another_member"
        case .outsideStatedAvailability: return "outside_stated_availability"
        case .noVenueBetweenThem: return "no_venue_between_them"
        case .unavailableToYou: return "unavailable_to_you"
        }
    }

    /// A date a member can read, with no time of day on it.
    ///
    /// The time is dropped deliberately: these sentences are about when a member may be introduced
    /// again, and a minute is a precision the rule does not have. `dateStyle: .medium` gives
    /// "13 Oct 2026" in English rather than "10/13/26", which cannot be misread as a day and month
    /// the other way round.
    ///
    /// NOT in the member's own locale, and the doc comment used to claim it was. These sentences
    /// are built where `memberFacingReason` is read, and the server reads it:
    /// `AutomaticGreetStatus`
    /// carries the finished string, so the formatter runs in the SERVER's locale and time zone.
    /// The claim is dropped rather than the behaviour changed, because the type already sends
    /// `clearsAt` alongside the sentence and a client that wants the member's own formatting has
    /// the date to do it with.
    private static func readable(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        return formatter.string(from: date)
    }

    /// One sentence a member would recognise, for item S-C14's surface.
    ///
    /// Written in the second person and about the member who is ASKING, which is why several cases
    /// carry `isScanner`: "You are in the middle of meeting somebody" and "The person we would
    /// introduce you to is already meeting somebody else" are the same rule and not the same
    /// sentence. No dash punctuation anywhere, per the project's copy rule.
    public var memberFacingReason: String {
        switch self {
        case .pairCooldown(let until):
            // The DATE, not "a while". The model holds it, the scan logs it, and a member told
            // "we wait a while" cannot tell a day from a month. GOAL_LOOP20 Phase S-I, rows
            // UFC-007 and UX-SL-006.
            return "You two were introduced recently. We can introduce you again after "
                + "\(Self.readable(until))."
        case .memberCapReached(let isScanner, let count, let cap, let until):
            guard isScanner else {
                // About the OTHER member, so it says as little as the rest of that family does.
                // `AutomaticGreetGate.redactedForTheAsker` collapses it further before it leaves
                // the server; this is the sentence the log keeps.
                return "The person we would introduce you to has had as many introductions as we "
                    + "send for now."
            }
            // COUNT, not the cap, and not "today".
            //
            // It printed the cap, so a member who received five when the cap is three was told
            // they had three, and `count` was bound to `_` and read nowhere in the file. And
            // "today" is a claim about the window, which
            // `AUTOMATIC_GREET_MEMBER_CAP_WINDOW_SECONDS`
            // makes server tunable, so the sentence became false the first time anybody set it to
            // anything but a day. The moment it clears is carried by the case, so it is said
            // instead of guessed at.
            return "You have had \(count) automatic introductions, which is as many as we send "
                + "(\(cap)). We can introduce you to somebody again after \(Self.readable(until))."
        case .alreadyInAGreet(let isScanner):
            return isScanner
                ? "You are in the middle of meeting somebody."
                : "They are already meeting somebody else."
        case .pendingGreetUnanswered:
            return "We already introduced you and nobody has answered yet."
        case .alreadyMet(let until):
            guard let until else { return "You two have already met." }
            return "You two have already met. We can introduce you again after "
                + "\(Self.readable(until))."
        case .busy(let isScanner, _):
            return isScanner
                ? "You said you are busy right now."
                : "They said they are busy right now."
        case .automaticGreetsOff(let isScanner):
            return isScanner
                ? "Auto greets is off, so we are not introducing you to anybody."
                : "They have Auto greets off."
        case .hiddenFromNearby(let isScanner):
            return isScanner ? "You are hidden right now." : "They are hidden right now."
        case .blocked:
            return "One of you blocked the other."
        case .unreachable:
            return "They cannot receive an introduction right now."
        case .unverified(let isScanner):
            return isScanner
                ? "Your email address is not verified yet."
                : "Their account is not verified yet."
        case .moderationFlagged:
            return "That profile is under review."
        case .frozenByAnotherMember:
            return "Somebody else has the next chance to greet them."
        case .outsideStatedAvailability(let isScanner):
            return isScanner
                ? "This is outside the hours you said you are open to meeting."
                : "This is outside the hours they said they are open to meeting."
        case .unavailableToYou:
            // Deliberately says nothing about them. Row SEC-004: what stops it is theirs.
            return "We cannot introduce you to them right now."
        case .noVenueBetweenThem:
            return "There is nowhere between you two to meet."
        }
    }
}
