import Foundation


/// The honest cost of a blacklist: how many otherwise-eligible matches a preference removes, so the
/// UI can warn before a member narrows themselves into an empty pool.
public struct ExclusionWarning: Codable, Hashable {
    public let excludedMatchCount: Int
    public let excludedFraction: Double
    public let reason: String

    public init(excludedMatchCount: Int, excludedFraction: Double, reason: String) {
        self.excludedMatchCount = excludedMatchCount
        self.excludedFraction = excludedFraction
        self.reason = reason
    }
}
