//
//  PublicLink.swift
//  AkinFrontBackModels
//

import Foundation

/// A canonical public Map Mates link of the form `https://mapmates.co/<kind>/<code>`.
///
/// Shared by the server, iOS app, and App Clip so link generation and parsing stay in sync.
public struct PublicLink: Equatable, Hashable, Codable, Sendable {

    /// Default public host for all generated Map Mates links.
    public static let defaultProductionHost: URL = URL(string: "https://mapmates.co")!

    /// Maximum allowed length for the opaque code segment.
    public static let maxCodeLength = 128

    /// Legacy nested physical QR path prefix kept as a permanent alias.
    public static let legacyStickerPathPrefix = ["appClips", "referral", "venueToUser", "q"]

    /// Legacy referral path kept as a permanent alias.
    public static let legacyReferralPath = "/appClips/referral/venueToUser"

    public let kind: PublicLinkKind
    public let code: String

    public init?(kind: PublicLinkKind, code: String) {
        let trimmed = code.trimmingCharacters(in: .whitespacesAndNewlines)
        guard Self.isValidCode(trimmed) else { return nil }
        self.kind = kind
        self.code = trimmed
    }

    /// Parses a `/<kind>/<code>` URL or the legacy `/appClips/referral/venueToUser/q/<code>` alias.
    public init?(url: URL) {
        let parts = url.path
            .split(separator: "/")
            .map(String.init)
            .filter { $0.isEmpty == false }

        if parts.count == 2,
           let parsedKind = PublicLinkKind(pathSegment: parts[0]),
           Self.isValidCode(parts[1]) {
            self.kind = parsedKind
            self.code = parts[1]
            return
        }

        if parts.count == Self.legacyStickerPathPrefix.count + 1,
           Array(parts.prefix(Self.legacyStickerPathPrefix.count)) == Self.legacyStickerPathPrefix,
           Self.isValidCode(parts[Self.legacyStickerPathPrefix.count]) {
            self.kind = .sticker
            self.code = parts[Self.legacyStickerPathPrefix.count]
            return
        }

        return nil
    }

    /// Convenience initializer from a raw URL string.
    public init?(urlString: String) {
        let trimmed = urlString.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let url = URL(string: trimmed) else { return nil }
        self.init(url: url)
    }

    /// Builds the canonical URL on the given host (defaults to `https://mapmates.co`).
    public func url(host: URL = Self.defaultProductionHost) -> URL {
        var components = URLComponents(url: host, resolvingAgainstBaseURL: false) ?? URLComponents()
        components.path = "/\(kind.canonicalPath)/\(code)"
        components.query = nil
        components.fragment = nil
        return components.url ?? host
            .appendingPathComponent(kind.canonicalPath)
            .appendingPathComponent(code)
    }

    /// Canonical URL string on the given host.
    public func urlString(host: URL = Self.defaultProductionHost) -> String {
        url(host: host).absoluteString
    }

    private static func isValidCode(_ value: String) -> Bool {
        guard value.isEmpty == false, value.count <= maxCodeLength else { return false }
        return value.unicodeScalars.allSatisfy { scalar in
            !CharacterSet.whitespacesAndNewlines.contains(scalar)
                && !CharacterSet.controlCharacters.contains(scalar)
                && scalar != "/"
                && scalar != "?"
                && scalar != "#"
        }
    }
}

/// Result of parsing any incoming Map Mates App Clip or Universal Link URL, new or legacy.
public enum ParsedIncomingLink: Equatable, Sendable {
    case publicLink(PublicLink)
    case legacyVenueStaffScan(correlationIdentifier: String)
    case legacyCustomerReferral(
        venueIdentifier: String,
        advertInstanceIdentifier: UUID?,
        referrerName: String?
    )
}

public extension PublicLink {

    /// Parses either a new `PublicLink` or a legacy `/appClips/referral/venueToUser?...` link.
    static func parseIncoming(url: URL) -> ParsedIncomingLink? {
        if let link = PublicLink(url: url) {
            return .publicLink(link)
        }

        guard let components = URLComponents(url: url, resolvingAgainstBaseURL: false),
              components.path == legacyReferralPath else {
            return nil
        }

        let items = components.queryItems ?? []
        let role = items.first { $0.name == VenueScanRole.queryItemName }?.value
        if role == VenueScanRole.venue.rawValue {
            guard let correlationID = items.first(where: { $0.name == "correlationID" })?.value,
                  correlationID.isEmpty == false else {
                return nil
            }
            return .legacyVenueStaffScan(correlationIdentifier: correlationID)
        }

        if let role, role != VenueScanRole.customer.rawValue {
            return nil
        }

        guard let venueID = items.first(where: { $0.name == "venueID" })?.value,
              venueID.isEmpty == false else {
            return nil
        }
        let advertRaw = items.first(where: { $0.name == "advertInstanceID" })?.value
        let advertID = advertRaw.flatMap(UUID.init(uuidString:))
        if advertRaw != nil && advertID == nil {
            return nil
        }
        let referrer = items.first(where: { $0.name == "referrerName" })?.value
        return .legacyCustomerReferral(
            venueIdentifier: venueID,
            advertInstanceIdentifier: advertID,
            referrerName: referrer
        )
    }
}
