import Foundation

/// A click, attributed to the campaign and slot only.
public struct AdClick: Codable, Hashable {
    public let campaignID: UUID
    public let placement: AdPlacement
    public let at: Date  // swiftlint:disable:this identifier_name
    public init(
        campaignID: UUID,
        placement: AdPlacement,
        at: Date  // swiftlint:disable:this identifier_name
    ) {
        self.campaignID = campaignID
        self.placement = placement
        self.at = at
    }
}
