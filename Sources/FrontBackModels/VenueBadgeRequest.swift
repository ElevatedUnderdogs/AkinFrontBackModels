import Foundation
import StrongContractClient

/// `GET /venueBadges/badge-light.svg` and `badge-dark.svg`: the image a venue's website embeds.
/// The server serves them as static files, so these contracts name the paths both sides agree on.
///
/// Exception to the POST-body rule: third-party venue websites embed these in HTML
/// `<img src="...">` tags, and browsers fetch `<img>` sources only with GET, from Vapor's
/// `Public/venueBadges/` static directory.
public typealias VenueBadgeRequest = Request<Empty, Data>
extension VenueBadgeRequest {

    public static var venueBadgeLight: Self {
        .init(
            path: "\(VenueBadgeStyle.folder)/\(VenueBadgeStyle.light.fileName)",
            method: .get, contentType: "image/svg+xml", assertHasAccessToken: false
        )
    }

    public static var venueBadgeDark: Self {
        .init(
            path: "\(VenueBadgeStyle.folder)/\(VenueBadgeStyle.dark.fileName)",
            method: .get, contentType: "image/svg+xml", assertHasAccessToken: false
        )
    }

    /// The contract for one style.
    public static func venueBadge(style: VenueBadgeStyle) -> Self {
        switch style {
        case .light: return venueBadgeLight
        case .dark: return venueBadgeDark
        }
    }
}
