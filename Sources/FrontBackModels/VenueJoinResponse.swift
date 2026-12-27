import Foundation

/// What the server says after a venue joins through a scanned code.
public struct VenueJoinResponse: Codable, Equatable, Sendable {

    /// The venue the join was recorded against.
    public let venueName: String

    /// The link the venue's own code encodes. Built server side so the venue's code
    /// and every printed code share one generator.
    public let referralURLString: String

    public init(venueName: String, referralURLString: String) {
        self.venueName = venueName
        self.referralURLString = referralURLString
    }
}
