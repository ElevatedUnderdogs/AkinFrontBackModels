import Foundation

public struct VenueExclusionWarning: Codable, Equatable {
    public let excludedCount: Int
    public let otherMemberCount: Int
    public let excludedFraction: Double
    public let candidateCount: Int

    public init(
        excludedCount: Int,
        otherMemberCount: Int,
        excludedFraction: Double,
        candidateCount: Int
    ) {
        self.excludedCount = excludedCount
        self.otherMemberCount = otherMemberCount
        self.excludedFraction = excludedFraction
        self.candidateCount = candidateCount
    }
}
