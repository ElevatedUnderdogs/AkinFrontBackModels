import Foundation
import Callable

// testManualGreetInitiatedStart
// testAlternativeTimeNegotiationThis
// - accept
// - reject
// testAlternativeTimeNegotiationOther
// - aceppt
// - reject
// testDismissBeforeAgree // regular rejections
// testDismissAfterAgree // Counts as a special kind of rejection... this could count against them.
// testCloseAppAfterConfirmedMet // close app, dismiss etc. don't count as rejections after
// confirmed met as a rejection.. has no effect.
// testCloseAppBeforeConfirmedMet // Maybe we need to add a closeAccepted Event where the user sees
// the rejected screen after swiping up to close the app?
// testRedRejectAfterOtherWaiting // Show it didn't work out screen.
// testRedReejctAtStartAutomatic // maybe hide greet, if one user rejects an automatic before the
// other user even sees it... They don't need to know they were rejected..
// testRedRejectAtStartOtherManual
// Test exceededTravelTimeAllowance // not getting closer

// MARK: - Event enum (top-level) with helpers
public enum GreetAction: Codable, Sendable, Hashable, Equatable, ActionStringConvertible {

    /// When a user taps or swipes on another user to try to meet them now.
    ///  **UI Effect:**
    /// It can affect the alert text, instead of "We think you may want to meet", "They'd like to
    /// meet you".
    case manualGreetInitiated

    // MARK: - negotiation
    /// The associated value represents a time from the agreement to meet that they would like to
    /// leave.
    ///  For example, if both agree to meet in 30 minutes at 5:00PM, then both users should aim to
    /// start traveling no later than
    ///  5:30PM
    ///  **UI Effect:** May prompt a user asking if they would like to meet at an alternative time.
    case agreedToMeet(Int)

    /// In the negotiation.
    case rejectTime(Int)

    /// Associated value in minutes.
    case travelTimeToVenue(changedTo: Int)

    /// Associated value in meters.
    case travelDistanceToVenue(changedTo: Double)

    // MARK: - Greet closers.
    /// The current verbiage in the app ui is "dismiss" which is essentially rejecting the meetup
    /// with the other person
    /// altogether.
    ///  **UI Effect:** Should navigate to a "sorry it didn't work out screen"
    case dismissGreet

    /// A rejection of the other user.
    case closeApp

    case tappedRedVoipReject

    /// Maybe this shouldn't translate to a rejection... But a warning to the other user.  That they
    /// aren't getting closer, and we will keep track of that.  you can keep waiting if you'd like.
    /// If you are moving in a way that the travel time is growing past a certain point/allowance,
    ///  then the greet may auto close.  When current > (start + allowance), then auto-close.
    /// - starting travel time.
    /// - allowance
    /// - current travel time.
    case notGettingCloser(start: Int, allowance: Int, current: Int)

    // MARK: - CallKit activity

    /// A user initiated a VoIP call to the other participant.
    /// The associated `CallType` distinguishes the purpose of the call.
    case callInitiated(CallType)

    /// The recipient answered an incoming VoIP call.
    case callAnswered(CallType)

    /// The recipient actively declined an incoming VoIP call.
    case callDeclined(CallType)

    /// Either party ended an in-progress VoIP call.
    case callEnded(CallType)

    /// The other user has viewed the greet screen. Used to track
    /// whether the "no response" call offer should appear.
    case viewedGreetScreen

    // MARK: - Conclusion.
    case confirmedMet

    case rated(Int, outOf: Int)

    public var isTravelTimeUpdate: Bool {
        if case .travelTimeToVenue = self {
            return true
        }
        return false
    }

    public var isDistanceUpdate: Bool {
        if case .travelDistanceToVenue = self {
            return true
        }
        return false
    }

    public var travelTime: Int? {
        if case .travelTimeToVenue(let changedTo) = self {
            return changedTo
        }
        return nil
    }

    public var travelDistance: Double? {
        if case .travelDistanceToVenue(let changedTo) = self {
            return changedTo
        }
        return nil
    }

    public var isRated: Bool {
        if case .rated = self {
            return true
        }
        return false
    }

    public var isAgreeToMeet: Bool {
        if case .agreedToMeet = self {
            return true
        }
        return false
    }

    public var isRejectMeet: Bool {
        if case .rejectTime = self {
            return true
        }
        return false
    }

    /// If the case is agreedToMeet then this returns the time in minutes.
    public var agreeToTime: Int? {
        if case .agreedToMeet(let int) = self {
            return int
        }
        return nil
    }

    /// Whether this action represents any CallKit-related activity.
    public var isCallKitAction: Bool {
        switch self {
        case .callInitiated, .callAnswered, .callDeclined, .callEnded:
            return true
        default:
            return false
        }
    }

    /// The `CallType` associated with a CallKit action, if any.
    public var callType: CallType? {
        switch self {
        case .callInitiated(let callType),
             .callAnswered(let callType),
             .callDeclined(let callType),
             .callEnded(let callType):
            return callType
        default:
            return nil
        }
    }

    /// Whether this action indicates the other user viewed the greet screen.
    public var isViewedGreetScreen: Bool {
        if case .viewedGreetScreen = self {
            return true
        }
        return false
    }
}
