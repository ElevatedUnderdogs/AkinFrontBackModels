import Foundation

/// Struct version of `ContextCompatibility` Model, used for Codable operations.
public struct ContextCompatibilityStruct: Codable {

    public var id: UUID
    public var isIntroduced: Bool
    public var compatibility: Double?
    public var rawCompatibilityScore: Double?
    public var minThreshold: Double?
    public var accepted: Bool
    public var rejected: Bool
    public var createdAt: Date?
    public var updatedAt: Date?
    public var userID: UUID
    public var relatedUserID: UUID
    public var contextID: UUID
    public var userRelationID: UUID?
    public var contextRaw: String

    /// Initializer for `ContextCompatibilityStruct`.
    init(
        id: UUID,
        isIntroduced: Bool,
        compatibility: Double? = nil,
        rawCompatibilityScore: Double? = nil,
        minThreshold: Double? = nil,
        accepted: Bool,
        rejected: Bool,
        createdAt: Date? = nil,
        updatedAt: Date? = nil,
        userID: UUID,
        relatedUserID: UUID,
        contextID: UUID,
        userRelationID: UUID? = nil,
        contextRaw: String
    ) {
        self.id = id
        self.isIntroduced = isIntroduced
        self.compatibility = compatibility
        self.rawCompatibilityScore = rawCompatibilityScore
        self.minThreshold = minThreshold
        self.accepted = accepted
        self.rejected = rejected
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.userID = userID
        self.relatedUserID = relatedUserID
        self.contextID = contextID
        self.userRelationID = userRelationID
        self.contextRaw = contextRaw
    }
}
