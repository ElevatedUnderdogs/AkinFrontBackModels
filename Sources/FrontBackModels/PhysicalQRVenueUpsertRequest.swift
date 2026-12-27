import Foundation

/// Creates or updates a venue the admin is standing at.
public struct PhysicalQRVenueUpsertRequest: Codable, Sendable, Equatable, Hashable {
    public let name: String
    public let address: String
    public let latitude: Double
    public let longitude: Double
    public let googlePlaceID: String?

    public init(
        name: String,
        address: String,
        latitude: Double,
        longitude: Double,
        googlePlaceID: String?
    ) {
        self.name = name
        self.address = address
        self.latitude = latitude
        self.longitude = longitude
        self.googlePlaceID = googlePlaceID
    }
}
