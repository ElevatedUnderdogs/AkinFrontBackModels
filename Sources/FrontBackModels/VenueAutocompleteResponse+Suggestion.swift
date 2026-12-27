import Foundation

extension VenueAutocompleteResponse {
    public struct Suggestion: Codable, Hashable, Sendable {
        public let placePrediction: PlacePrediction?

        public init(placePrediction: PlacePrediction?) {
            self.placePrediction = placePrediction
        }
    }
}
