import Foundation

/// - Parameter photoUri: Google's short-lived image address; it carries no API key.
public struct VenuePhotoAddressResponse: Codable, Hashable, Sendable {
    public let photoUri: String

    public init(photoUri: String) {
        self.photoUri = photoUri
    }
}
