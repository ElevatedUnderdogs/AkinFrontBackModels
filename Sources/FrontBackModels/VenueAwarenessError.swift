import Foundation

// MARK: - Errors

/// Every way the venue awareness layer can refuse, each with enough context to
/// diagnose without opening the caller.
///
/// One enum rather than five types so a caller can switch exhaustively, with each
/// case carrying its own payload so no two cases produce the same message.
public enum VenueAwarenessError: Error, Equatable, Sendable, CustomStringConvertible {

    /// No venue exists for the identifier the caller sent.
    case unknownVenue(identifier: String)

    /// The venue exists but has no timezone, so its day cannot be divided into
    /// shifts. Not defaulted to UTC: a closing shift in Los Angeles bucketed as a
    /// UTC morning merges the evening crew with the next morning's.
    case venueHasNoTimeZone(venueName: String)

    /// The venue carries a timezone string the system does not recognise.
    case venueTimeZoneNotRecognized(venueName: String, identifier: String)

    /// The outcome string in the request body is not one of the five outcomes.
    case malformedOutcome(received: String, accepted: [String])

    /// The correlation identifier names a card that was shown too long ago to be the
    /// one being reported on, or one that was never recorded.
    case staleCorrelationIdentifier(identifier: String, ageInSeconds: Int?)

    /// The venue has no pitch budget left in this window.
    case pitchBudgetExhausted(venueName: String, shiftBucket: VenueShiftBucket, reason: String)

    /// An hour outside 0 through 23 reached the bucketing function.
    case hourOutsideDay(hour: Int)

    /// The greet named by the request does not exist, so no venue can be resolved.
    case unknownGreet(identifier: String)

    /// The caller is not one of the two participants in the greet they named.
    case callerNotInGreet(callerIdentifier: String, greetIdentifier: String)

    /// The failure said in one line, naming the venue and the value that broke it.
    public var description: String {
        switch self {
        case .unknownVenue(let identifier):
            return """
            No venue is stored under the identifier "\(identifier)". Eligibility \
            cannot be decided for a venue the server does not have, and answering \
            eligible would introduce Map Mates to a venue no report can ever be \
            attributed to.
            """

        case .venueHasNoTimeZone(let venueName):
            return """
            The venue "\(venueName)" has no timezone, so its day cannot be divided \
            into shifts. Bucketing it in UTC instead would merge a closing crew with \
            the next morning's crew, which is the exact bombardment the shift key \
            exists to prevent.
            """

        case .venueTimeZoneNotRecognized(let venueName, let identifier):
            return """
            The venue "\(venueName)" carries the timezone identifier "\(identifier)", \
            which this system does not recognise. A guess would put the venue's \
            shifts on the wrong clock.
            """

        case .malformedOutcome(let received, let accepted):
            return """
            The outcome "\(received)" is not one this endpoint accepts. The accepted \
            outcomes are \(accepted.joined(separator: ", ")). An unrecognized outcome \
            is not recorded as a skip, because a skip is itself a reportable answer.
            """

        case .staleCorrelationIdentifier(let identifier, let ageInSeconds):
            let age = ageInSeconds.map { "\($0) seconds old" } ?? "of unknown age"
            return """
            The correlation identifier "\(identifier)" is \(age) and does not match a \
            card this server recorded showing. Recording the outcome against it would \
            attribute a report to the wrong introduction.
            """

        case .pitchBudgetExhausted(let venueName, let shiftBucket, let reason):
            return """
            The venue "\(venueName)" has no introduction budget left in the \
            \(shiftBucket.rawValue) shift. \(reason)
            """

        case .hourOutsideDay(let hour):
            return """
            The hour \(hour) is outside 0 through 23, so no shift bucket covers it. \
            This is a caller mistake rather than a venue state.
            """

        case .unknownGreet(let identifier):
            return """
            No greet is stored under the identifier "\(identifier)". The venue a meet \
            happened at is resolved through the greet, so without one there is no \
            venue to decide about.
            """

        case .callerNotInGreet(let callerIdentifier, let greetIdentifier):
            return """
            The user "\(callerIdentifier)" is not a participant in the greet \
            "\(greetIdentifier)". Only the two people who met may report what \
            happened at the venue they met at.
            """
        }
    }
}
