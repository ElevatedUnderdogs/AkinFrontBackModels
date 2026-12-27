import Foundation

public struct NearbyEmptyStateResponse: Codable, Hashable, Equatable {

    // MARK: Clout
    public let userJoinRank: Int
    public let cloutLocationDescription: String?

    // MARK: Benchmark
    public let wantsBenchmarkNotifications: Bool
    public let nearbyUserCount: Int

    /// If none is saved for this then send the user's sign in email.
    public let defaultEmail: String

    // MARK: Forecast game
    /// Reminder for the date that was guessed.
    public let wantsCalendarReminder: Bool
    public let savedForecastDate: Date?
    public let actualDateOfBenchmark: Date?

    // MARK: ui setting preference
    public let hideFoundingMemberTile: Bool

    public init(
        userJoinRank: Int,
        wantsBenchmarkNotifications: Bool,
        nearbyUserCount: Int,
        wantsCalendarReminder: Bool,
        savedForecastDate: Date?,
        defaultEmail: String,
        cloutLocationDescription: String?,
        hideFoundingMemberTile: Bool,
        actualDateOfBenchmark: Date?
    ) {
        self.userJoinRank = userJoinRank
        self.wantsBenchmarkNotifications = wantsBenchmarkNotifications
        self.nearbyUserCount = nearbyUserCount
        self.wantsCalendarReminder = wantsCalendarReminder
        self.savedForecastDate = savedForecastDate
        self.defaultEmail = defaultEmail
        self.cloutLocationDescription = cloutLocationDescription
        self.hideFoundingMemberTile = hideFoundingMemberTile
        self.actualDateOfBenchmark = actualDateOfBenchmark
    }
}
