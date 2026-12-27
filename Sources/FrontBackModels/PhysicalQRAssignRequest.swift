import Foundation

/// Assigns one physical code to a venue.
public struct PhysicalQRAssignRequest: Codable, Sendable, Equatable, Hashable {
    public let code: String
    public let venueInternalID: UUID
    public let materialType: String?
    public let latitude: Double?
    public let longitude: Double?
    public let confirmReassign: Bool?

    public init(
        code: String,
        venueInternalID: UUID,
        materialType: String?,
        latitude: Double?,
        longitude: Double?,
        confirmReassign: Bool?
    ) {
        self.code = code
        self.venueInternalID = venueInternalID
        self.materialType = materialType
        self.latitude = latitude
        self.longitude = longitude
        self.confirmReassign = confirmReassign
    }
}
