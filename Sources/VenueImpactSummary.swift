import Foundation

// MARK: - Data Contracts

public struct VenueImpactSummary: Hashable, Codable, Equatable {

    public let venue: ImpactVenue

    /// Total users sent to the venue from this app regardless of the reason why sent them.
    public let totalUsersSentToVenue: Int

    public let employeeImpactSummaries: [ImpactEmployeeSummary]

    public init(
        venue: ImpactVenue,
        totalUsersSentToVenue: Int,
        employeeImpactSummaries: [ImpactEmployeeSummary]
    ) {
        self.venue = venue
        self.totalUsersSentToVenue = totalUsersSentToVenue
        self.employeeImpactSummaries = employeeImpactSummaries
    }
}
