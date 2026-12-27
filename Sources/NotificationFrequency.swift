import Foundation

public enum NotificationFrequency: String, CaseIterable, Identifiable, Codable, Equatable, Hashable {
    case hourly = "Hourly"
    case daily = "Daily"
    case weekly = "Weekly"
    case monthly = "Monthly"
    case never = "Never"
    case unrestricted = "Unrestricted"

    public var id: String { self.rawValue }
}
