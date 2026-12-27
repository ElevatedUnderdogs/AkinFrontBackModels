import Foundation

// MARK: - Venue logo

/// Asks for a venue's logo. Send the Google place identifier when the code carries one;
/// otherwise send
/// the venue name with a latitude and longitude so the server can find the place itself.
/// - Parameters:
///   - placeId: Google's place identifier, without the `places/` prefix.
///   - name: The venue name, used only when there is no place identifier.
///   - latitude: Where the venue is, used only with the name.
///   - longitude: Where the venue is, used only with the name.
public struct VenueLogoPayload: Codable, Hashable, Sendable {
    public let placeId: String?
    public let name: String?
    public let latitude: Double?
    public let longitude: Double?

    public init(
        placeId: String? = nil,
        name: String? = nil,
        latitude: Double? = nil,
        longitude: Double? = nil
    ) {
        self.placeId = placeId
        self.name = name
        self.latitude = latitude
        self.longitude = longitude
    }
}
