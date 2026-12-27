import Foundation

/// The rendered advertisement. Content only: no UUID, no user reference. This is enforced by a
/// compiled test that reflects over the type and rejects any user-identifier-shaped field.
public struct AdCreative: Codable, Hashable {
    public let headline: String
    public let bodyText: String
    public let imageURL: URL?
    public let callToAction: String
    public let disclosure: AdDisclosureLabel

    public init(
        headline: String,
        bodyText: String,
        imageURL: URL?,
        callToAction: String,
        disclosure: AdDisclosureLabel
    ) {
        self.headline = headline
        self.bodyText = bodyText
        self.imageURL = imageURL
        self.callToAction = callToAction
        self.disclosure = disclosure
    }
}
