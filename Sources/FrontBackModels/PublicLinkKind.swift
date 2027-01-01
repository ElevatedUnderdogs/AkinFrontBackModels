//
//  PublicLinkKind.swift
//  AkinFrontBackModels
//

import Foundation

/// Short path segment identifying a public Map Mates link on `https://mapmates.co/<kind>/<code>`.
///
/// Adding a new App Clip or universal link experience only requires adding a case here
/// and handling it in the server and client switches. No AASA or Worker route change is needed.
public enum PublicLinkKind: String, Codable, CaseIterable, Equatable, Hashable, Sendable {

    /// Physical window sticker or table tent QR code (`mapmates.co/q/<CODE>`).
    case sticker = "q"

    /// A venue's own shareable link with a short venue code (`mapmates.co/p/<CODE>`).
    /// Uses `p` (place) because `/v/<token>` is reserved for email verification links.
    case venue = "p"

    /// Venue staff scanning a member's Quick favor code (`mapmates.co/s/<TOKEN>`).
    /// Also the legacy Quick favor link, shown before the code carried a role.
    case staff = "s"

    /// Venue management scanning a member's Quick favor code (`mapmates.co/m/<TOKEN>`).
    /// Shares the pitch's `staffScanToken` with the staff link; only the kind differs.
    case management = "m"

    /// Reserved for joining a venue's team (`mapmates.co/team/<CODE>`). Not yet implemented.
    case team = "team"

    /// Reserved for claiming a venue (`mapmates.co/claim/<CODE>`). Not yet implemented.
    case claim = "claim"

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

    /// Whether this kind is a Quick favor scan link (`/s/` or `/m/`).
    public var isQuickFavorScan: Bool {
        quickFavorAudience != nil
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
}
