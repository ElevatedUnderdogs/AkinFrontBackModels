import Foundation

extension VenueOutcomeReport {
    /// Which surface filed the report, so a later one can outrank an earlier.
    public enum Source: String, Codable, Equatable, Sendable, CaseIterable {
        case card
        case ratingScreen
    }
}
