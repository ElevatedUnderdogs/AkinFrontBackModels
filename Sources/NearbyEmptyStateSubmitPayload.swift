import Foundation

public struct NearbyEmptyStateSubmitPayload: Codable, Hashable, Equatable {

    // MARK: Notify for Benchmarks.
    public let email: String
    public let notifyForLocalBenchmarks: Bool

    // MARK: Forecast game
    public let forecastDate: Date?
    public let wantsCalendarReminder: Bool
    public let forecastLocationHash: String

    // MARK: offload work on client.
    public let locationDescription: String

    // MARK: ui setting preference
    public let hideFoundingMemberTile: Bool

    public let targetBenchMark: Int

    public init(
        email: String,
        notifyForLocalBenchmarks: Bool,
        forecastDate: Date?,
        forecastLocationHash: String,
        hideFoundingMemberTile: Bool,
        wantsCalendarReminder: Bool,
        locationDescription: String,
        targetBenchMark: Int
    ) {
        self.email = email
        self.notifyForLocalBenchmarks = notifyForLocalBenchmarks
        self.forecastDate = forecastDate
        self.hideFoundingMemberTile = hideFoundingMemberTile
        self.wantsCalendarReminder = wantsCalendarReminder
        self.locationDescription = locationDescription
        self.forecastLocationHash = forecastLocationHash
        self.targetBenchMark = targetBenchMark
    }
}
