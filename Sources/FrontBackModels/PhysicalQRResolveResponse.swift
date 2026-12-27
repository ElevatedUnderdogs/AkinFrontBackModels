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

    public init(
        code: String,
        status: String,
        materialType: String?,
        venueID: String?,
        venueInternalID: String?,
        venueName: String?,
        advertInstanceID: String?,
        referrerName: String?
    ) {
        self.code = code
        self.status = status
        self.materialType = materialType
        self.venueID = venueID
        self.venueInternalID = venueInternalID
        self.venueName = venueName
        self.advertInstanceID = advertInstanceID
        self.referrerName = referrerName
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
            referrerName: nil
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
            referrerName: nil
        )
    }
}
