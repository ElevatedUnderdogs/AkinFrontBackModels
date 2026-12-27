import Foundation

// MARK: - Who scanned

/// Which experience a scan should open.
///
/// Carried in the link rather than guessed from context, because the same printed
/// path serves a customer arriving and a venue being introduced, and the two want
/// opposite screens. An unrecognized value is an error rather than a silent fall
/// through to the customer path: a venue owner shown the consumer tagline learns
/// nothing about why they were asked to scan.
public enum VenueScanRole: String, Codable, Sendable, Equatable, CaseIterable {

    /// Somebody who might come to the venue. The behaviour every printed code has
    /// had until now, and the behaviour of a link that names no role at all.
    case customer

    /// Somebody who works at or runs the venue.
    case venue

    /// The query item name this role travels under.
    public static let queryItemName = "role"

    /// Resolves the role from a raw query value.
    ///
    /// - A nil or empty value is `customer`, which keeps every code printed before
    ///   roles existed working exactly as it did.
    /// - A recognized value is that role.
    /// - Anything else throws, because silently treating "owner" or "staff" as a
    ///   customer would send a venue owner to the consumer screen with no trace of
    ///   why, and would attribute their scan to the wrong funnel.
    public static func resolve(rawValue: String?) throws -> VenueScanRole {
        guard let rawValue, rawValue.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false else {
            return .customer
        }

        let trimmed = rawValue.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let role = VenueScanRole(rawValue: trimmed) else {
            throw VenueScanRoleError.unrecognized(
                received: trimmed,
                accepted: VenueScanRole.allCases.map(\.rawValue)
            )
        }
        return role
    }
}
