import Foundation

/// Where a venue logo address came from.
public enum VenueLogoSource: String, Codable, Hashable, Sendable {
    /// The icon the venue publishes on its own website.
    case website
    /// A photo of the venue from Google, used when the website has no usable icon.
    case photo
    /// Nothing was found, so `logoUrl` is nil and the client shows the venue initials.
    case none
}
