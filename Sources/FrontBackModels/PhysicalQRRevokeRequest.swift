import Foundation

/// Revokes a physical code so it can no longer resolve to a venue.
public struct PhysicalQRRevokeRequest: Codable, Sendable, Equatable, Hashable {
    public let code: String
    public let reason: String?

    public init(code: String, reason: String? = nil) {
        self.code = code
        self.reason = reason
    }
}
