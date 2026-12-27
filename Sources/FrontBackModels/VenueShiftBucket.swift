import Foundation

// MARK: - Shift buckets

/// A named part of a venue's day, so the morning crew and the evening crew are
/// tracked as different audiences.
///
/// The point is not analytics. It is that four customers meeting at the same bar on
/// the same evening must not produce four introductions to the same bartender, while
/// the person opening the next morning has genuinely not heard it.
public enum VenueShiftBucket: String, Codable, Sendable, Hashable, CaseIterable {

    /// 00:00 to 05:59 local.
    case overnight

    /// 06:00 to 10:59 local.
    case morning

    /// 11:00 to 14:59 local.
    case midday

    /// 15:00 to 17:59 local.
    case afternoon

    /// 18:00 to 21:59 local.
    case evening

    /// 22:00 to 23:59 local.
    case lateNight

    /// The bucket an hour of the local clock falls in.
    ///
    /// Total over 0 through 23. Any other value is a programming error rather than a
    /// venue state, so it throws rather than picking a bucket.
    public static func forLocalHour(_ hour: Int) throws -> VenueShiftBucket {
        switch hour {
        case 0...5: return .overnight
        case 6...10: return .morning
        case 11...14: return .midday
        case 15...17: return .afternoon
        case 18...21: return .evening
        case 22...23: return .lateNight
        default:
            throw VenueAwarenessError.hourOutsideDay(hour: hour)
        }
    }

    /// The bucket a moment falls in, for a venue whose timezone is known.
    ///
    /// - Parameters:
    ///   - date: the moment to bucket.
    ///   - timeZoneIdentifier: the venue's IANA timezone identifier. Optional
    ///     because the venue table genuinely has no timezone column today, so a
    ///     missing one is a state that occurs, not a hypothetical.
    ///   - venueName: carried into the error so a log line names the venue.
    public static func forDate(
        _ date: Date,
        timeZoneIdentifier: String?,
        venueName: String
    ) throws -> VenueShiftBucket {
        guard let timeZoneIdentifier, timeZoneIdentifier.isEmpty == false else {
            throw VenueAwarenessError.venueHasNoTimeZone(venueName: venueName)
        }

        guard let timeZone = TimeZone(identifier: timeZoneIdentifier) else {
            throw VenueAwarenessError.venueTimeZoneNotRecognized(
                venueName: venueName,
                identifier: timeZoneIdentifier
            )
        }

        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = timeZone
        return try forLocalHour(calendar.component(.hour, from: date))
    }
}
