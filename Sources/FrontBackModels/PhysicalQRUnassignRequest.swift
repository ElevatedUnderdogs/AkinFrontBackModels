import Foundation

/// Clears a code's venue assignment.
public struct PhysicalQRUnassignRequest: Codable, Sendable, Equatable, Hashable {
    public let code: String
    public let reason: String?

    public init(code: String, reason: String? = nil) {
        self.code = code
        self.reason = reason
    }
}
