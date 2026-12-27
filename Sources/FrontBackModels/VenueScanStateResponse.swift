import Foundation

/// Whether a scan has landed, and nothing else.
///
/// Deliberately narrow. The card asks this on a timer while it is on screen, so
/// every field here is a field polled repeatedly; anything the card does not act on
/// is bandwidth spent for nothing and a surface for a future leak.
public struct VenueScanStateResponse: Codable, Equatable, Sendable {

    /// When the venue scanned, or nil if nobody has.
    ///
    /// A date rather than a flag, so the client can tell a scan that has just landed
    /// from one it already knew about without keeping its own bookkeeping, and so a
    /// log of a support case says when.
    public let venueScannedAt: Date?

    public init(venueScannedAt: Date?) {
        self.venueScannedAt = venueScannedAt
    }
}
