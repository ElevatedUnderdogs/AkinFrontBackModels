import Foundation

/// The caller's whole reservation book, for the surface that lists what they
/// are waiting on and lets them let one go.
public struct ReservationSummary: Codable, Hashable, Equatable, Sendable {

    public let targetUserID: UUID
    public let targetName: String
    public let targetProfileImage: String
    public let position: Int
    public let queueLength: Int
    public let reservedAt: Date
    public let expiresAt: Date

    public init(
        targetUserID: UUID,
        targetName: String,
        targetProfileImage: String,
        position: Int,
        queueLength: Int,
        reservedAt: Date,
        expiresAt: Date
    ) {
        self.targetUserID = targetUserID
        self.targetName = targetName
        self.targetProfileImage = targetProfileImage
        self.position = position
        self.queueLength = queueLength
        self.reservedAt = reservedAt
        self.expiresAt = expiresAt
    }
}
