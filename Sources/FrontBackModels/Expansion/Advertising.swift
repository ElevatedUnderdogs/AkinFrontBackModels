import Foundation

// Swath A contracts (item 1.9): the cross-platform advertising surface.
// The creative carries no field capable of holding a user identifier: targeting is expressed
// against an ideal profile and question answers, never against a person, and impressions and
// clicks reference only the campaign.

/// The permitted disclosure strings for a labelled advertisement. A closed enum so a creative cannot
/// ship without a store-policy-compliant label.
public enum AdDisclosureLabel: String, Codable, CaseIterable, Hashable {
    case sponsored = "Sponsored"
    case ad = "Ad"  // swiftlint:disable:this identifier_name
    case paidPartnership = "Paid partnership"
}
