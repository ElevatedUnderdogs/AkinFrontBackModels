import Foundation

/// One venue near the admin.
public struct PhysicalQRNearbyVenue: Codable, Sendable, Equatable, Hashable, Identifiable {
    public let id: UUID
    public let name: String
    public let address: String
    public let latitude: Double
    public let longitude: Double
    public let distanceMeters: Double
    public let googlePlaceID: String?
    public let awarenessState: String
    public let activeCodeCount: Int

    public init(
        id: UUID,
        name: String,
        address: String,
        latitude: Double,
        longitude: Double,
        distanceMeters: Double,
        googlePlaceID: String?,
        awarenessState: String,
        activeCodeCount: Int
    ) {
        self.id = id
        self.name = name
        self.address = address
        self.latitude = latitude
        self.longitude = longitude
        self.distanceMeters = distanceMeters
        self.googlePlaceID = googlePlaceID
        self.awarenessState = awarenessState
        self.activeCodeCount = activeCodeCount
    }
}
