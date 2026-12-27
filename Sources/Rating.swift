import Foundation

// Request public structure for rating a greet
public struct Rating: Codable {
    public let otherUserId: UUID
    public let rating: Double

    public init(otherUserId: UUID, rating: Double) {
        self.otherUserId = otherUserId
        self.rating = rating
    }
}
