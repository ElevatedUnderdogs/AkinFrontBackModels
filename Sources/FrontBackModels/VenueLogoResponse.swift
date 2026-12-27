import Foundation

/// - Parameters:
///   - logoUrl: An https address for the image, or nil when none was found.
///   - source: Where `logoUrl` came from.
///
/// Exception to the POST-body rule: `logoUrl` stays a direct GET address for the image. A URL lets
/// the server move images to another host or CDN (S3, R2) without a client update or proxying the
/// bytes, and it keeps standard HTTP caching.
public struct VenueLogoResponse: Codable, Hashable, Sendable {
    public let logoUrl: String?
    public let source: VenueLogoSource

    public init(logoUrl: String?, source: VenueLogoSource) {
        self.logoUrl = logoUrl
        self.source = source
    }
}
