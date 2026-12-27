import Foundation

extension VenueAutocompleteResponse {
    public struct PlacePrediction: Codable, Hashable, Sendable {
        public let placeId: String
        public let structuredFormat: StructuredFormat

        public init(placeId: String, structuredFormat: StructuredFormat) {
            self.placeId = placeId
            self.structuredFormat = structuredFormat
        }
    }
}
