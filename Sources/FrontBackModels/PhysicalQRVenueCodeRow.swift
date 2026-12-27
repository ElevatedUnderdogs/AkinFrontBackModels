import Foundation

/// One physical code assigned to a venue.
public struct PhysicalQRVenueCodeRow: Codable, Sendable, Equatable, Hashable {
    public let code: String
    public let status: String
    public let materialType: String
    public let venueID: UUID?
    public let venueName: String?
    public let advertInstanceID: UUID?
    public let assignedAt: Date?
    public let scanCount: Int

    public init(
        code: String,
        status: String,
        materialType: String,
        venueID: UUID?,
        venueName: String?,
        advertInstanceID: UUID?,
        assignedAt: Date?,
        scanCount: Int
    ) {
        self.code = code
        self.status = status
        self.materialType = materialType
        self.venueID = venueID
        self.venueName = venueName
        self.advertInstanceID = advertInstanceID
        self.assignedAt = assignedAt
        self.scanCount = scanCount
    }
}
