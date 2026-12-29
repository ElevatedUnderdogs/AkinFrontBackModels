import Foundation

/// Assigns one physical code to a venue.
public struct PhysicalQRAssignRequest: Codable, Sendable, Equatable, Hashable {
    public let code: String
    public let venueInternalID: UUID
    public let materialType: String?
    public let latitude: Double?
    public let longitude: Double?
    public let confirmReassign: Bool?
    /// The person's own words for the material, used only when `materialType` is `other`.
    /// Added after the other fields; a body without it decodes with `nil`.
    public let materialNote: String?

    public init(
        code: String,
        venueInternalID: UUID,
        materialType: String?,
        latitude: Double?,
        longitude: Double?,
        confirmReassign: Bool?,
        materialNote: String? = nil
    ) {
        self.code = code
        self.venueInternalID = venueInternalID
        self.materialType = materialType
        self.latitude = latitude
        self.longitude = longitude
        self.confirmReassign = confirmReassign
        self.materialNote = materialNote
    }
}
