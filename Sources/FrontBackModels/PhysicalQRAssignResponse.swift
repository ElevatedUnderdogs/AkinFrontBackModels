import Foundation

/// Body of a successful assign.
public struct PhysicalQRAssignResponse: Codable, Sendable, Equatable, Hashable {
    public let code: String
    public let status: String
    public let materialType: String
    public let venueInternalID: UUID
    public let venueGooglePlaceID: String
    public let venueName: String
    public let advertInstanceID: UUID
    public let alreadyAssignedToSameVenue: Bool
    /// The person's own words for the material, when `materialType` is `other`. `nil` otherwise or from older servers.
    public let materialNote: String?

    public init(
        code: String,
        status: String,
        materialType: String,
        venueInternalID: UUID,
        venueGooglePlaceID: String,
        venueName: String,
        advertInstanceID: UUID,
        alreadyAssignedToSameVenue: Bool,
        materialNote: String? = nil
    ) {
        self.code = code
        self.status = status
        self.materialType = materialType
        self.venueInternalID = venueInternalID
        self.venueGooglePlaceID = venueGooglePlaceID
        self.venueName = venueName
        self.advertInstanceID = advertInstanceID
        self.alreadyAssignedToSameVenue = alreadyAssignedToSameVenue
        self.materialNote = materialNote
    }
}
