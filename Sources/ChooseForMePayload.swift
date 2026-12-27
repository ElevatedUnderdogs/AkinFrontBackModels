import Foundation

public struct ChooseForMePayload: Codable, Hashable, Equatable, Sendable {

    /// The caller's position at the moment they tapped. The server measures
    /// candidates from here rather than from the caller's last stored fix, for
    /// the same reason the nearby fetch does.
    public let coordinates: Coordinates

    public init(coordinates: Coordinates) {
        self.coordinates = coordinates
    }
}
