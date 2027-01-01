import Foundation

/// The eligibility answer, plus everything the card needs to render honestly.
public struct VenueEligibilityResponse: Codable, Equatable, Sendable {

    /// Whether the client should show the card at all.
    public let isEligible: Bool

    /// Present exactly when `isEligible` is false.
    public let suppressionReason: String?

    /// The venue as the customer would name it, for the card's own sentence.
    public let venueName: String

    /// The Google Place identifier the venue is stored under, when it has one.
    ///
    /// The client needs it to build a scannable link, and it cannot derive it: the
    /// client's `Venue` carries a name, an address, and coordinates, and no
    /// identifier at all. Optional because a venue row created before Places
    /// lookups genuinely has none, and a code built without one still resolves to
    /// the venue by name on the landing page.
    public let venueGooglePlaceIdentifier: String?

    /// What the server believes about this venue, so the client can log a refusal.
    public let awarenessState: VenueAwarenessState

    /// Which part of the venue's day this falls in, in the venue's own timezone.
    public let shiftBucket: VenueShiftBucket

    /// This venue's own referral count for the current month. Zero is a real answer
    /// and is rendered as one, never padded.
    public let usersSentToVenueThisMonth: Int

    /// Which period that count covers, in words, on the venue's own clock.
    public let periodDescription: String

    /// Staff at this venue who already have referral codes, so the customer can tell
    /// whether the person in front of them needs the introduction at all.
    public let participatingStaffNames: [String]

    /// Which arm of the motivation experiment this user is in. Stable per user.
    public let experimentArm: VenueMotivationArm

    /// Opaque short token for the venue staff scan link (`mapmates.co/s/<token>`),
    /// minted when the card is eligible. Optional so older servers stay wire-compatible.
    public let staffScanToken: String?

    public init(
        isEligible: Bool,
        suppressionReason: String?,
        venueName: String,
        venueGooglePlaceIdentifier: String?,
        awarenessState: VenueAwarenessState,
        shiftBucket: VenueShiftBucket,
        usersSentToVenueThisMonth: Int,
        periodDescription: String = "",
        participatingStaffNames: [String],
        experimentArm: VenueMotivationArm,
        staffScanToken: String? = nil
    ) {
        self.isEligible = isEligible
        self.suppressionReason = suppressionReason
        self.venueName = venueName
        self.venueGooglePlaceIdentifier = venueGooglePlaceIdentifier
        self.awarenessState = awarenessState
        self.shiftBucket = shiftBucket
        self.usersSentToVenueThisMonth = usersSentToVenueThisMonth
        self.periodDescription = periodDescription
        self.participatingStaffNames = participatingStaffNames
        self.experimentArm = experimentArm
        self.staffScanToken = staffScanToken
    }

    /// Same reason as ``VenueScanResponse``: the app in somebody's pocket is older
    /// than the server it is talking to, always.
    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        isEligible = try container.decode(Bool.self, forKey: .isEligible)
        suppressionReason = try container.decodeIfPresent(String.self, forKey: .suppressionReason)
        venueName = try container.decode(String.self, forKey: .venueName)
        venueGooglePlaceIdentifier = try container.decodeIfPresent(
            String.self, forKey: .venueGooglePlaceIdentifier
        )
        awarenessState = try container.decode(VenueAwarenessState.self, forKey: .awarenessState)
        shiftBucket = try container.decode(VenueShiftBucket.self, forKey: .shiftBucket)
        usersSentToVenueThisMonth = try container.decode(
            Int.self, forKey: .usersSentToVenueThisMonth
        )
        participatingStaffNames = try container.decode(
            [String].self, forKey: .participatingStaffNames
        )
        experimentArm = try container.decode(VenueMotivationArm.self, forKey: .experimentArm)

        periodDescription = try container.decodeIfPresent(
            String.self, forKey: .periodDescription
        ) ?? ""
        staffScanToken = try container.decodeIfPresent(
            String.self, forKey: .staffScanToken
        )
    }
}
