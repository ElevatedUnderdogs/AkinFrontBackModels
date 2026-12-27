import Foundation

extension VenueDetailsResponse {
    /// Google's `LocalizedText`.
    public struct DisplayName: Codable, Hashable, Sendable {
        public let text: String?

        public init(text: String?) {
            self.text = text
        }
    }
}
