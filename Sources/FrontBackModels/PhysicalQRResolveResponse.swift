import Foundation

/// Result of resolving one printed physical code. HTTP 200 for every known status.
public struct PhysicalQRResolveResponse: Codable, Sendable, Equatable, Hashable {
    public let code: String
    public let status: String
    public let materialType: String?
    public let venueID: String?
    public let venueInternalID: String?
    public let venueName: String?
    public let advertInstanceID: String?
    public let referrerName: String?
    /// The person's own words for the material, when `materialType` is `other`. `nil` otherwise or from older servers.
    public let materialNote: String?
    /// Whether the signed-in account that asked may move this code: an admin, or the person who assigned it.
    /// `nil` when the request carried no account, or from a server that predates the flag.
    public let canMove: Bool?
    /// Whether the signed-in account may remove this code from its venue (unassign): an admin, or the person
    /// who assigned it. `nil` from a server that predates the flag; callers then fall back to `canMove`.
    public let canUnassign: Bool?
    /// When the current placement was made. `nil` when the code is not placed, or from an older server.
    public let assignedAt: Date?
    /// The placed venue's street address. `nil` when the code is not placed, or from an older server.
    public let venueAddress: String?
    /// Whether the signed-in account that asked made the current placement. `nil` when the request carried
    /// no account, or from an older server. Never names another account.
    public let assignedByViewer: Bool?

    public init(
        code: String,
        status: String,
        materialType: String?,
        venueID: String?,
        venueInternalID: String?,
        venueName: String?,
        advertInstanceID: String?,
        referrerName: String?,
        materialNote: String? = nil,
        canMove: Bool? = nil,
        canUnassign: Bool? = nil,
        assignedAt: Date? = nil,
        venueAddress: String? = nil,
        assignedByViewer: Bool? = nil
    ) {
        self.code = code
        self.status = status
        self.materialType = materialType
        self.venueID = venueID
        self.venueInternalID = venueInternalID
        self.venueName = venueName
        self.advertInstanceID = advertInstanceID
        self.referrerName = referrerName
        self.materialNote = materialNote
        self.canMove = canMove
        self.canUnassign = canUnassign
        self.assignedAt = assignedAt
        self.venueAddress = venueAddress
        self.assignedByViewer = assignedByViewer
    }

    /// A code the inventory does not know.
    public static func unknown(code: String) -> PhysicalQRResolveResponse {
        PhysicalQRResolveResponse(
            code: code,
            status: "unknown",
            materialType: nil,
            venueID: nil,
            venueInternalID: nil,
            venueName: nil,
            advertInstanceID: nil,
            referrerName: nil,
            materialNote: nil,
            canMove: nil
        )
    }

    /// A minted or revoked code that is not currently assigned to a venue.
    public static func inactive(
        code: String,
        status: String,
        materialType: String?
    ) -> PhysicalQRResolveResponse {
        PhysicalQRResolveResponse(
            code: code,
            status: status,
            materialType: materialType,
            venueID: nil,
            venueInternalID: nil,
            venueName: nil,
            advertInstanceID: nil,
            referrerName: nil,
            materialNote: nil,
            canMove: nil
        )
    }
}
