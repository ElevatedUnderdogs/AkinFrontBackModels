import Foundation

/// Who a campaign wants to reach, expressed as a profile shape and answer set, never as identities.
public struct AdTargeting: Codable, Hashable {
    public let questionIDs: [UUID]
    public let idealProfileID: UUID
    public let minProfileMatch: Double

    public init(questionIDs: [UUID], idealProfileID: UUID, minProfileMatch: Double) {
        self.questionIDs = questionIDs
        self.idealProfileID = idealProfileID
        self.minProfileMatch = minProfileMatch
    }
}
