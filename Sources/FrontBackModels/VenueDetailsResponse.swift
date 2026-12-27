import Foundation

/// One place, as Google's Place Details returns it.
public struct VenueDetailsResponse: Codable, Hashable, Sendable {

    public let id: String?
    public let displayName: DisplayName?
    public let formattedAddress: String?
    public let location: Location?
    public let googleMapsUri: String?
    public let types: [String]?
    public let photos: [Photo]?

    public init(
        id: String?,
        displayName: DisplayName?,
        formattedAddress: String?,
        location: Location?,
        googleMapsUri: String?,
        types: [String]?,
        photos: [Photo]?
    ) {
        self.id = id
        self.displayName = displayName
        self.formattedAddress = formattedAddress
        self.location = location
        self.googleMapsUri = googleMapsUri
        self.types = types
        self.photos = photos
    }
}
