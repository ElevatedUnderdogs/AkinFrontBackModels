import Foundation

/// One person at a venue, and what they have produced.
public struct VenueStaffSummary: Codable, Equatable, Sendable, Identifiable {

    /// The staff member's name, as the venue's own report shows it.
    public let employeeName: String

    /// How many people this person has referred to the app.
    public let referralsCount: Int

    /// Identity for list rendering. Names are unique within one venue's report.
    public var id: String { employeeName }

    public init(employeeName: String, referralsCount: Int) {
        self.employeeName = employeeName
        self.referralsCount = referralsCount
    }
}
