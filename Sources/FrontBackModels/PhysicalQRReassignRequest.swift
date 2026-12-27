import Foundation

/// Moves an assigned code to a different venue.
public struct PhysicalQRReassignRequest: Codable, Sendable, Equatable, Hashable {
    public let code: String
    public let toVenueInternalID: UUID
    public let reason: String?
    public let latitude: Double?
    public let longitude: Double?

    public init(
        code: String,
        toVenueInternalID: UUID,
        reason: String?,
        latitude: Double?,
        longitude: Double?
    ) {
        self.code = code
        self.toVenueInternalID = toVenueInternalID
        self.reason = reason
        self.latitude = latitude
        self.longitude = longitude
    }
}
