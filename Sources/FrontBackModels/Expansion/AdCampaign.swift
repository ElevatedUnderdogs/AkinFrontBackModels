import Foundation

/// A campaign: its creatives, its targeting, and its placement. The campaign id is a campaign id,
/// never a member id.
public struct AdCampaign: Codable, Hashable, Identifiable {
    public let id: UUID
    public let name: String
    public let targeting: AdTargeting
    public let creatives: [AdCreative]
    public let placement: AdPlacement

    public init(id: UUID, name: String, targeting: AdTargeting, creatives: [AdCreative], placement: AdPlacement) {
        self.id = id
        self.name = name
        self.targeting = targeting
        self.creatives = creatives
        self.placement = placement
    }
}
