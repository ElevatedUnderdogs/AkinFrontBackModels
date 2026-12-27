/// A click, attributed to the campaign and slot only.
public struct AdClick: Codable, Hashable {
    public let campaignID: UUID
    public let placement: AdPlacement
    public let at: Date
    public init(campaignID: UUID, placement: AdPlacement, at: Date) {
        self.campaignID = campaignID
        self.placement = placement
        self.at = at
    }
}
