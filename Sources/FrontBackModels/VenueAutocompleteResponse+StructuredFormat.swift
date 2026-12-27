import Foundation

extension VenueAutocompleteResponse {
    public struct StructuredFormat: Codable, Hashable, Sendable {
        public let mainText: TextBlock
        public let secondaryText: TextBlock?

        public init(mainText: TextBlock, secondaryText: TextBlock?) {
            self.mainText = mainText
            self.secondaryText = secondaryText
        }
    }
}
