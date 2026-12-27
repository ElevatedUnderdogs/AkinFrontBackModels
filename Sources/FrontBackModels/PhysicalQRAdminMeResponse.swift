import Foundation

/// Whether the signed-in account is a physical QR admin.
public struct PhysicalQRAdminMeResponse: Codable, Sendable, Equatable, Hashable {
    public let isAdmin: Bool
    public let adminID: String

    public init(isAdmin: Bool, adminID: String) {
        self.isAdmin = isAdmin
        self.adminID = adminID
    }
}
