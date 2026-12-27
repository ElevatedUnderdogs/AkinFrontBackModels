import Foundation

// MARK: - Photo address

/// - Parameters:
///   - placeId: Google's place identifier, without the `places/` prefix.
///   - photoId: The last part of a photo `name` (`places/<placeId>/photos/<photoId>`).
///   - maxWidthPx: The width to ask Google for; the server clamps it, and nil uses its default.
public struct VenuePhotoAddressPayload: Codable, Hashable, Sendable {
    public let placeId: String
    public let photoId: String
    public let maxWidthPx: Int?

    public init(placeId: String, photoId: String, maxWidthPx: Int? = nil) {
        self.placeId = placeId
        self.photoId = photoId
        self.maxWidthPx = maxWidthPx
    }
}
