import Foundation

/// Which surface an outcome came from.
///
/// A string on the wire and on the row, an enum here, so a comparison cannot be
/// made against a typo.
public enum VenueOutcomeSource: String, Codable, CaseIterable, Sendable {
    case card
    case ratingScreen
    /// The venue itself, through the App Clip. Outranks both customer surfaces.
    case venueBranch
}
