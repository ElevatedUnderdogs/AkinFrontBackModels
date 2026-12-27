import Foundation

// MARK: - The venue side of the scan

/// What the App Clip tells the server when somebody at a venue scans.
///
/// Unauthenticated on purpose. The whole point of the venue branch is that a
/// bartender can see the venue's own number without an account, an install, or a
/// password, so the only thing identifying this scan is the correlation identifier
/// the customer's code carried.
public struct VenueScanReport: Codable, Equatable, Sendable {

    /// The identifier the customer's code carried. Joins this scan to the card that
    /// produced it.
    public let clientCorrelationIdentifier: String

    /// The role the link named, as it appeared. Sent raw rather than parsed so the
    /// server records what was actually scanned when the value is unrecognized.
    public let roleRawValue: String

    /// Which video the scanner asked for, once they pick. Nil on the first call,
    /// which is the scan itself.
    public let audience: VenueAudience?

    public init(
        clientCorrelationIdentifier: String,
        roleRawValue: String,
        audience: VenueAudience? = nil
    ) {
        self.clientCorrelationIdentifier = clientCorrelationIdentifier
        self.roleRawValue = roleRawValue
        self.audience = audience
    }
}
