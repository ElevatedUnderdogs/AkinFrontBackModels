import Foundation

public struct ExclusionCostResponse: Codable {
    public let excludedCount: Int
    public let totalCandidates: Int
    public let excludedFraction: Double

    public init(excludedCount: Int, totalCandidates: Int, excludedFraction: Double) {
        self.excludedCount = excludedCount
        self.totalCandidates = totalCandidates
        self.excludedFraction = excludedFraction
    }
}
