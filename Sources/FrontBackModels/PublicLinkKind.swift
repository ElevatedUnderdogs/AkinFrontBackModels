//
//  PublicLinkKind.swift
//  AkinFrontBackModels
//

import Foundation

/// Identifies a public Map Mates link on https://mapmates.co/<kind>/<code>.
///
/// Each kind has one readable canonical path segment, used for every newly generated link and QR,
/// plus older path segments that stay accepted as permanent aliases.
///
/// The Codable raw value stays the original short segment (q, p, s, m) so older apps and
/// servers keep decoding kind in JSON payloads.
///
/// Adding a new App Clip or universal link experience only requires adding a case here
/// and handling it in the server and client switches. No AASA or Worker route change is needed.
public enum PublicLinkKind: String, Codable, CaseIterable, Equatable, Hashable, Sendable {

    /// A join link (mapmates.co/join/<CODE>): a physical window sticker or table tent code
    /// (alias q), or a venue's own shareable short code (alias p).
    /// The server looks up the physical code first, then the venue short code.
    case sticker = "q"

    /// A venue's own shareable link with a short venue code, folded into join.
    /// mapmates.co/p/<CODE> stays accepted as an alias and resolves as a venue short code only.
    /// Uses p (place) because /v/<token> is reserved for email verification links.
    case venue = "p"

    /// Venue staff scanning a member's Quick favor code (mapmates.co/staff/<TOKEN>, alias s).
    /// Also the legacy Quick favor link, shown before the code carried a role.
    case staff = "s"

    /// Venue management scanning a member's Quick favor code (mapmates.co/manager/<TOKEN>, alias m).
    /// Shares the pitch's staffScanToken with the staff link; only the kind differs.
    case management = "m"

    /// Reserved for joining a venue's team (mapmates.co/team/<CODE>). Not yet implemented.
    case team = "team"

    /// Reserved for claiming a venue (mapmates.co/claim/<CODE>). Not yet implemented.
    case claim = "claim"

    /// The readable path segment used in every newly generated link and QR code.
    public var canonicalPath: String {
        switch self {
        case .sticker, .venue:
            return "join"
        case .staff:
            return "staff"
        case .management:
            return "manager"
        case .team:
            return "team"
        case .claim:
            return "claim"
        }
    }

    /// Older path segments that stay accepted for this kind.
    public var aliasPaths: [String] {
        switch self {
        case .sticker:
            return ["q"]
        case .venue:
            return ["p"]
        case .staff:
            return ["s"]
        case .management:
            return ["m"]
        case .team, .claim:
            return []
        }
    }

    /// Every path segment accepted for this kind: the canonical one first, then aliases.
    public var acceptedPaths: [String] {
        [canonicalPath] + aliasPaths
    }

    /// The kind a URL path segment names, canonical or alias, or nil when no kind uses it.
    ///
    /// join names the sticker kind: the server then looks up the physical code first and the
    /// venue short code second. p keeps naming the venue kind so older venue share links behave as before.
    public init?(pathSegment: String) {
        let segment = pathSegment.lowercased()
        if segment == "join" {
            self = .sticker
            return
        }
        guard let match = Self.allCases.first(where: { kind in
            kind.rawValue == segment || kind.aliasPaths.contains(segment) || kind.canonicalPath == segment
        }) else {
            return nil
        }
        self = match
    }

    /// Whether this link kind has an active experience implemented end to end.
    public var isImplemented: Bool {
        switch self {
        case .sticker, .venue, .staff, .management:
            return true
        case .team, .claim:
            return false
        }
    }

    /// The Quick favor audience this link kind names, or nil when the link is not a Quick favor scan.
    public var quickFavorAudience: VenueAudience? {
        switch self {
        case .management:
            return .ownerOrManager
        case .staff:
            return .counterStaff
        case .sticker, .venue, .team, .claim:
            return nil
        }
    }

    /// Whether this kind is a Quick favor scan link (/staff/ or /manager/).
    public var isQuickFavorScan: Bool {
        quickFavorAudience != nil
    }

    /// Whether this kind is a join link: a physical code or a venue share code (/join/, /q/, /p/).
    public var isJoinLink: Bool {
        switch self {
        case .sticker, .venue:
            return true
        case .staff, .management, .team, .claim:
            return false
        }
    }

    /// The Quick favor link kind for the audience chosen on the Manager / Staff switch.
    public static func quickFavorScan(for audience: VenueAudience) -> PublicLinkKind {
        switch audience {
        case .ownerOrManager:
            return .management
        case .counterStaff:
            return .staff
        }
    }

    /// Decodes the wire value, accepting the original short value, the canonical path, or an alias.
    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        let raw = try container.decode(String.self)
        guard let kind = PublicLinkKind(rawValue: raw) ?? PublicLinkKind(pathSegment: raw) else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Unknown public link kind: \(raw)"
            )
        }
        self = kind
    }
}
