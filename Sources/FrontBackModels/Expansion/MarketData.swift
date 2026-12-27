import Foundation

// Anonymous market-data contracts. Answers are aggregate only, floored by a
// minimum cohort size and perturbed by noise, so no buyer can isolate a person.

/// The smallest cohort an answer may describe. Below this, an answer is refused rather than returned.
public let KAnonymityFloor: Int = 100

/// A named aggregate question against the member base. Detail of the query language is Phase 10's;
/// the contract that travels between client and server is the id and its human description.
public struct MarketQuery: Codable, Hashable, Identifiable {
    public let id: UUID
    public let description: String
    public init(id: UUID, description: String) {
        self.id = id
        self.description = description
    }
}
