import Foundation

/// Names the venue whose assigned codes should be listed.
public struct PhysicalQRVenueCodesPayload: Codable, Sendable, Equatable, Hashable {
    public let venueID: UUID

    public init(venueID: UUID) {
        self.venueID = venueID
    }
}
