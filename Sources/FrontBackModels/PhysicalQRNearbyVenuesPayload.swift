import Foundation

/// Location and optional filters for nearby venue lookup.
public struct PhysicalQRNearbyVenuesPayload: Codable, Sendable, Equatable, Hashable {
    public let latitude: Double
    public let longitude: Double
    public let query: String?
    public let radiusMeters: Double?
    public let limit: Int?

    public init(
        latitude: Double,
        longitude: Double,
        query: String? = nil,
        radiusMeters: Double? = nil,
        limit: Int? = nil
    ) {
        self.latitude = latitude
        self.longitude = longitude
        self.query = query
        self.radiusMeters = radiusMeters
        self.limit = limit
    }
}
