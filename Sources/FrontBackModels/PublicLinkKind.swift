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
    case staff = "s"

    /// Reserved for joining a venue's team (`mapmates.co/team/<CODE>`). Not yet implemented.
    case team = "team"

    /// Reserved for claiming a venue (`mapmates.co/claim/<CODE>`). Not yet implemented.
    case claim = "claim"

    /// Whether this link kind has an active experience implemented end to end.
    public var isImplemented: Bool {
        switch self {
        case .sticker, .venue, .staff:
            return true
        case .team, .claim:
            return false
        }
    }
}
