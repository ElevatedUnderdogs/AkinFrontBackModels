import Foundation

// Swath S contracts (item 1.7): subscription tiers and what each unlocks. Capabilities are the single
// vocabulary the whole system gates on, and tiers nest: a higher tier is a superset of a lower one.

/// One thing a paid tier can unlock. The gate everywhere reads a Capability, never a tier name, so a
/// repricing changes only the tier-to-capability map below, not every call site.
public enum Capability: String, Codable, CaseIterable, Hashable {
    case createContext
    case chooseVenues
    case blacklistVenues  // swiftlint:disable:this inclusive_language
    case negotiateVenues
    case unlimitedFreezes
    case unlimitedNearbyMeetups
    case reservations
    case compatibilityVisibility
    case algorithmChoice
    case additionalContexts
    case requiredQuestions
}
