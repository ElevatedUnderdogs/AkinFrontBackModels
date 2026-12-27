import Foundation

/// Deliberately NOT `Sendable`, unlike its siblings in this file.
///
/// It carries a `NearbyUser`, which reaches `ImageMetadata` and from there
/// `ModerationAssessment`, none of which are `Sendable` today. Claiming
/// conformance here would be a promise made on behalf of three types this file
/// does not own, and retrofitting the whole chain is a change to shared model
/// code that nothing in this feature needs.
public struct ChooseForMeResponse: Codable, Hashable, Equatable {

    public let outcome: ChooseForMeOutcome

    /// The chosen member, or `nil` when `outcome` is not `.chose`.
    public let chosen: NearbyUser?

    /// A short, honest sentence about WHY this person was chosen, shown to the
    /// user at the moment of reveal. The user is trusting an algorithm here, so
    /// the algorithm says something for itself.
    public let rationale: String?

    /// How many members were considered. Lets the reveal say "chosen from
    /// eleven nearby" rather than presenting a bare face.
    public let candidatesConsidered: Int

    public init(
        outcome: ChooseForMeOutcome,
        chosen: NearbyUser? = nil,
        rationale: String? = nil,
        candidatesConsidered: Int = 0
    ) {
        self.outcome = outcome
        self.chosen = chosen
        self.rationale = rationale
        self.candidatesConsidered = candidatesConsidered
    }
}
