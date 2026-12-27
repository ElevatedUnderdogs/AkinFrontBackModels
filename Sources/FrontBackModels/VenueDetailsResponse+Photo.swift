import Foundation

extension VenueDetailsResponse {
    /// One photo. `name` is shaped `places/<id>/photos/<id>`.
    public struct Photo: Codable, Hashable, Sendable {
        public let name: String

        public init(name: String) {
            self.name = name
        }
    }
}
