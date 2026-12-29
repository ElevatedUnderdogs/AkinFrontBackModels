import Foundation

/// HTTP 409 body when a code is already assigned to a different venue.
public struct PhysicalQRAssignConflictResponse: Codable, Sendable, Equatable, Hashable, Error {
    public let error: Bool
    public let reason: String
    public let existingVenueID: UUID
    public let existingVenueName: String
    public let assignedAt: Date?
    /// Whether the signed-in account may move this code here: an admin, or the person who assigned it.
    /// `nil` from a server that predates the flag; callers then fall back to the account's `canReassign`.
    public let canMove: Bool?

    public init(
        error: Bool,
        reason: String,
        existingVenueID: UUID,
        existingVenueName: String,
        assignedAt: Date?,
        canMove: Bool? = nil
    ) {
        self.error = error
        self.reason = reason
        self.existingVenueID = existingVenueID
        self.existingVenueName = existingVenueName
        self.assignedAt = assignedAt
        self.canMove = canMove
    }
}
