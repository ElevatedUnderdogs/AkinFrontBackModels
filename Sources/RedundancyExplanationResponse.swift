import Foundation

public struct RedundancyExplanationResponse: Codable, Equatable {
    public let discountedPairs: [DiscountedPair]

    public init(discountedPairs: [DiscountedPair]) {
        self.discountedPairs = discountedPairs
    }
}
