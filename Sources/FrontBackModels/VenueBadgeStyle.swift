import Foundation

// MARK: - Venue website badges

/// The two badge styles a venue pastes into its website.
public enum VenueBadgeStyle: String, Codable, CaseIterable, Hashable, Sendable {
    case light
    case dark

    /// The name of the SVG file the server holds for this style.
    public var fileName: String { "badge-\(rawValue).svg" }

    /// The folder the server serves the badges from, as a path component.
    public static var folder: String { "venueBadges" }
}
