import Foundation

public struct NearbyUserRequest: Codable, Hashable, Equatable {
    public let coordinates: Coordinates
    public let page: Int
    public let limit: Int

    public init(coordinates: Coordinates, page: Int, limit: Int) {
        self.coordinates = coordinates
        self.page = page
        self.limit = limit
    }
}
