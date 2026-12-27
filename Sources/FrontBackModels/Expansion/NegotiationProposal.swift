import Foundation


/// One member's proposal to meet at a specific venue, which the other can accept or counter.
public struct NegotiationProposal: Codable, Hashable {
    public let proposedVenue: VenueID
    public let alternativeVenues: [VenueID]
    public let note: String?

    public init(proposedVenue: VenueID, alternativeVenues: [VenueID] = [], note: String? = nil) {
        self.proposedVenue = proposedVenue
        self.alternativeVenues = alternativeVenues
        self.note = note
    }
}
