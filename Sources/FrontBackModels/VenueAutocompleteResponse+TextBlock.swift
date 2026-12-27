import Foundation

extension VenueAutocompleteResponse {
    public struct TextBlock: Codable, Hashable, Sendable {
        public let text: String

        public init(text: String) {
            self.text = text
        }
    }
}
