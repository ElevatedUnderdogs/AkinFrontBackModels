import Foundation

/// The venue record returned after an upsert.
public struct PhysicalQRVenuePayload: Codable, Sendable, Equatable, Hashable, Identifiable {
    public let id: UUID
    public let name: String
    public let address: String
    public let latitude: Double
    public let longitude: Double
    public let googlePlaceID: String?
    public let awarenessState: String

    public init(
        id: UUID,
        name: String,
        address: String,
        latitude: Double,
        longitude: Double,
        googlePlaceID: String?,
        awarenessState: String
    ) {
        self.id = id
        self.name = name
        self.address = address
        self.latitude = latitude
        self.longitude = longitude
        self.googlePlaceID = googlePlaceID
        self.awarenessState = awarenessState
    }
}
