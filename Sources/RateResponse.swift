import Foundation

// Response model for `rate(greetid:otherUser:rating:)` API call
public struct RateResponse: Codable {
    public var success: Bool
    public var newRating: Double?

    public init(success: Bool, newRating: Double? = nil) {
        self.success = success
        self.newRating = newRating
    }
}
