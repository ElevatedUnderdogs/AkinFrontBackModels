import Foundation


/// A buyer's remaining query allowance, so repeated narrow queries cannot reconstruct rows over time.
public struct QueryBudget: Codable, Hashable {
    public let ceiling: Int
    public let remaining: Int
    public init(ceiling: Int, remaining: Int) {
        self.ceiling = ceiling
        self.remaining = remaining
    }
}
