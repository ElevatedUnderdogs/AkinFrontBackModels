import Foundation


/// A member's standing venue choices for matching and meetups.
public struct VenuePreference: Codable, Hashable {
    public let preferred: [VenueID]
    public let blocked: [VenueID]
    public let negotiationProposal: NegotiationProposal?

    public init(preferred: [VenueID], blocked: [VenueID], negotiationProposal: NegotiationProposal? = nil) {
        self.preferred = preferred
        self.blocked = blocked
        self.negotiationProposal = negotiationProposal
    }
}
