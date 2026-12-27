/// An impression, attributed to the campaign and slot only, so reporting stays aggregate.
public struct AdImpression: Codable, Hashable {
    public let campaignID: UUID
    public let placement: AdPlacement
    public let at: Date
    public init(campaignID: UUID, placement: AdPlacement, at: Date) {
        self.campaignID = campaignID
        self.placement = placement
        self.at = at
    }
}
