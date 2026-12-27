import Foundation

/// HTTP 409 body when a code is already assigned to a different venue.
public struct PhysicalQRAssignConflictResponse: Codable, Sendable, Equatable, Hashable, Error {
    public let error: Bool
    public let reason: String
    public let existingVenueID: UUID
    public let existingVenueName: String
    public let assignedAt: Date?

    public init(
        error: Bool,
        reason: String,
        existingVenueID: UUID,
        existingVenueName: String,
        assignedAt: Date?
    ) {
        self.error = error
        self.reason = reason
        self.existingVenueID = existingVenueID
        self.existingVenueName = existingVenueName
        self.assignedAt = assignedAt
    }
}
