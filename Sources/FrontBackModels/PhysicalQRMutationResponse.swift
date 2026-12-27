import Foundation

/// Body of a successful reassign, unassign, or revoke.
public struct PhysicalQRMutationResponse: Codable, Sendable, Equatable, Hashable {
    public let code: String
    public let status: String
    public let materialType: String
    public let venueInternalID: UUID?
    public let advertInstanceID: UUID?

    public init(
        code: String,
        status: String,
        materialType: String,
        venueInternalID: UUID?,
        advertInstanceID: UUID?
    ) {
        self.code = code
        self.status = status
        self.materialType = materialType
        self.venueInternalID = venueInternalID
        self.advertInstanceID = advertInstanceID
    }
}
