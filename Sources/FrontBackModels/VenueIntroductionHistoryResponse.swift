import Foundation

/// Everything the transparency surface renders.
public struct VenueIntroductionHistoryResponse: Codable, Equatable, Sendable {

    /// Every introduction this customer has made, newest first.
    public let records: [VenueIntroductionRecord]

    /// How many of this user's introductions a venue actually scanned. Derived from
    /// `records` so the headline and the list can never disagree.
    public var scannedCount: Int {
        records.filter(\.wasScannedByVenue).count
    }

    /// How many venues went on to join.
    public var joinedCount: Int {
        records.filter(\.venueJoined).count
    }

    public init(records: [VenueIntroductionRecord]) {
        self.records = records
    }
}
