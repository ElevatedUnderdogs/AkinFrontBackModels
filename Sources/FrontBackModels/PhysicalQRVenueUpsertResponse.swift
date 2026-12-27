import Foundation

/// Body of a successful venue upsert.
public struct PhysicalQRVenueUpsertResponse: Codable, Sendable, Equatable, Hashable {
    public let venue: PhysicalQRVenuePayload

    public init(venue: PhysicalQRVenuePayload) {
        self.venue = venue
    }
}
