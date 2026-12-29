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
    /// The person's own words for the material, when `materialType` is `other`. `nil` otherwise or from older servers.
    public let materialNote: String?
    /// Whether the signed-in account may move this code: an admin, or the person who assigned it.
    /// `nil` from a server that predates the flag; callers then fall back to the account's `canReassign`.
    public let canMove: Bool?
    /// Whether the signed-in account may remove this code from its venue (unassign): an admin, or the person
    /// who assigned it. `nil` from a server that predates the flag; callers then fall back to `canMove`.
    public let canUnassign: Bool?

    public init(
        code: String,
        status: String,
        materialType: String,
        venueID: UUID?,
        venueName: String?,
        advertInstanceID: UUID?,
        assignedAt: Date?,
        scanCount: Int,
        materialNote: String? = nil,
        canMove: Bool? = nil,
        canUnassign: Bool? = nil
    ) {
        self.code = code
        self.status = status
        self.materialType = materialType
        self.venueID = venueID
        self.venueName = venueName
        self.advertInstanceID = advertInstanceID
        self.assignedAt = assignedAt
        self.scanCount = scanCount
        self.materialNote = materialNote
        self.canMove = canMove
        self.canUnassign = canUnassign
    }
}
