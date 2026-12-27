import Foundation

/// Where in the feed an ad may appear.
public struct AdPlacement: Codable, Hashable {
    public let slotIndexInFeed: Int
    public init(slotIndexInFeed: Int) { self.slotIndexInFeed = slotIndexInFeed }
}
