import Foundation

public struct ImpactEmployeeSummary: Identifiable, Hashable, Codable, Equatable {

    /// Employee who is referring user/s to this app.
    public let employeeName: String

    /// The number of user/s this employee has referred to this app.
    public let referralsCount: Int

    /// Estimated user/s routed due to/attributed to this employee's referrals.
    public let usersSentToVenue: Int

    public var id: String {
        "\(employeeName)-\(referralsCount)-\(usersSentToVenue)"
    }

    public init(
        employeeName: String,
        referralsCount: Int,
        usersSentToVenue: Int
    ) {
        self.employeeName = employeeName
        self.referralsCount = referralsCount
        self.usersSentToVenue = usersSentToVenue
    }
}
