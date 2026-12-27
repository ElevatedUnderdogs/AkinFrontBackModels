import Foundation

/// Venues near the admin.
public struct PhysicalQRNearbyVenuesResponse: Codable, Sendable, Equatable, Hashable {
    public let venues: [PhysicalQRNearbyVenue]

    public init(venues: [PhysicalQRNearbyVenue]) {
        self.venues = venues
    }
}
