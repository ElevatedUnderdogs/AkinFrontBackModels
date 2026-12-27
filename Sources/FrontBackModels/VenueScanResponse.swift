import Foundation

/// What the venue sees, and it is the venue's own numbers.
public struct VenueScanResponse: Codable, Equatable, Sendable {

    /// The venue the scanned code belongs to.
    public let venueName: String

    /// This venue's own count for the current month. The first thing the venue
    /// branch renders, because a venue owner has no reason to read a tagline.
    public let usersSentToVenueThisMonth: Int

    /// How many people at this venue already have referral codes.
    public let participatingStaffCount: Int

    /// Who those people are.
    ///
    /// A count alone told a regional manager that somebody here participates and
    /// nothing about who, which is the one thing a per-person report is for.
    public let participatingStaffNames: [String]

    /// What each of them has produced.
    ///
    /// Names alone still did not answer the question a per person report exists to
    /// answer. Empty on a response from a server that predates it.
    public let participatingStaff: [VenueStaffSummary]

    /// Which period the count covers, in words, on the venue's own clock.
    ///
    /// Stated rather than assumed. A number whose window is unstated cannot be
    /// reconciled against a till, and reconciling against a till is the whole
    /// argument for showing it.
    public let periodDescription: String

    /// True when this scan could not be joined to any card. The venue still sees
    /// their real number; what is missing is which introduction produced the scan.
    public let isOrphan: Bool

    /// Why it could not be joined. Present exactly when `isOrphan` is true, and
    /// never the word unknown: an orphan with no reason is a silently dropped row
    /// wearing a different name.
    public let orphanReason: String?

    /// The Google Place identifier, so the venue branch can build a code of the
    /// venue's own without another round trip.
    public let venueGooglePlaceIdentifier: String?

    /// The venue's own report page, complete with the key that opens it.
    ///
    /// Built by the server rather than assembled on the client from the place
    /// identifier. A Google Place identifier is a public fact about a business,
    /// obtainable for any address from Maps, so a report page addressed by that
    /// alone was an open directory: anybody could walk the identifier space and read
    /// off which named staff at which businesses take part and how much each of them
    /// has produced. The link is unguessable now, and the only way to be given one
    /// is to have scanned a real code at the venue it belongs to.
    ///
    /// Nil from a server that predates the change, and from an orphan scan, which
    /// has no venue to report on.
    public let venueReportURLString: String?

    /// How many days an introduction at this venue is held off once the venue
    /// declines, as the server computes it now.
    ///
    /// Sent so the venue branch can state the real wait instead of a number
    /// compiled into the App Clip. The wait is not a constant: a report that the
    /// staff were rude escalates it, so an App Clip that promised ninety days was
    /// telling a venue something the server had already changed. Nil from a server
    /// that predates this field, and the caller then says the wait without naming a
    /// length rather than guessing one.
    public let declineWaitDays: Int?

    /// The venue's own identifier. Nil from an older server, and from an orphan scan.
    public let venueIdentifier: UUID?

    public init(
        venueName: String,
        usersSentToVenueThisMonth: Int,
        participatingStaffCount: Int,
        participatingStaffNames: [String] = [],
        participatingStaff: [VenueStaffSummary] = [],
        periodDescription: String = "",
        isOrphan: Bool,
        orphanReason: String?,
        venueGooglePlaceIdentifier: String?,
        venueReportURLString: String? = nil,
        declineWaitDays: Int? = nil,
        venueIdentifier: UUID? = nil
    ) {
        self.venueName = venueName
        self.usersSentToVenueThisMonth = usersSentToVenueThisMonth
        self.participatingStaffCount = participatingStaffCount
        self.participatingStaffNames = participatingStaffNames
        self.participatingStaff = participatingStaff
        self.periodDescription = periodDescription
        self.isOrphan = isOrphan
        self.orphanReason = orphanReason
        self.venueGooglePlaceIdentifier = venueGooglePlaceIdentifier
        self.venueReportURLString = venueReportURLString
        self.declineWaitDays = declineWaitDays
        self.venueIdentifier = venueIdentifier
    }

    /// Decodes tolerantly, because an App Clip in the wild is always an older
    /// binary than the server it talks to.
    ///
    /// The synthesised decoder threw `keyNotFound` the first time a field was
    /// added, and the venue branch answered a real scan with "This code did not
    /// resolve. The data couldn't be read because it is missing", which is a
    /// sentence that blames the code in the customer's hand for a version skew.
    /// Every field added after the first release decodes with a default instead.
    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        venueName = try container.decode(String.self, forKey: .venueName)
        usersSentToVenueThisMonth = try container.decode(
            Int.self, forKey: .usersSentToVenueThisMonth
        )
        participatingStaffCount = try container.decode(Int.self, forKey: .participatingStaffCount)
        isOrphan = try container.decode(Bool.self, forKey: .isOrphan)
        orphanReason = try container.decodeIfPresent(String.self, forKey: .orphanReason)
        venueGooglePlaceIdentifier = try container.decodeIfPresent(
            String.self, forKey: .venueGooglePlaceIdentifier
        )

        participatingStaffNames = try container.decodeIfPresent(
            [String].self, forKey: .participatingStaffNames
        ) ?? []
        participatingStaff = try container.decodeIfPresent(
            [VenueStaffSummary].self, forKey: .participatingStaff
        ) ?? []
        periodDescription = try container.decodeIfPresent(
            String.self, forKey: .periodDescription
        ) ?? ""
        venueReportURLString = try container.decodeIfPresent(
            String.self, forKey: .venueReportURLString
        )
        declineWaitDays = try container.decodeIfPresent(Int.self, forKey: .declineWaitDays)
        venueIdentifier = try container.decodeIfPresent(UUID.self, forKey: .venueIdentifier)
    }
}
