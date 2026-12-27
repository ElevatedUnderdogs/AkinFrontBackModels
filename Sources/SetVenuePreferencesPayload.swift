import Foundation

public struct SetVenuePreferencesPayload: Codable {
    public let venueId: UUID
    public let stance: VenueStance

    public init(venueId: UUID, stance: VenueStance) {
        self.venueId = venueId
        self.stance = stance
    }
}
