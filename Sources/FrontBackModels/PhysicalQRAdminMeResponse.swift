import Foundation

/// What the signed-in account may do on the physical QR assignment screen.
///
/// Any signed-in member may bind an unassigned code to a venue. Moving, detaching,
/// and revoking a placed code stay with administrators. The capability flags were
/// added after `isAdmin`, so a body without them decodes with every flag equal to
/// `isAdmin`, which is what the older admin-only server meant.
public struct PhysicalQRAdminMeResponse: Codable, Sendable, Equatable, Hashable {
    public let isAdmin: Bool
    public let adminID: String
    public let canAssign: Bool
    public let canReassign: Bool
    public let canUnassign: Bool
    public let canRevoke: Bool

    private enum CodingKeys: String, CodingKey {
        case isAdmin
        case adminID
        case canAssign
        case canReassign
        case canUnassign
        case canRevoke
    }

    /// Flags left out follow `isAdmin`, so admins get everything and members get nothing.
    public init(
        isAdmin: Bool,
        adminID: String,
        canAssign: Bool? = nil,
        canReassign: Bool? = nil,
        canUnassign: Bool? = nil,
        canRevoke: Bool? = nil
    ) {
        self.isAdmin = isAdmin
        self.adminID = adminID
        self.canAssign = canAssign ?? isAdmin
        self.canReassign = canReassign ?? isAdmin
        self.canUnassign = canUnassign ?? isAdmin
        self.canRevoke = canRevoke ?? isAdmin
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let isAdmin = try container.decode(Bool.self, forKey: .isAdmin)
        self.init(
            isAdmin: isAdmin,
            adminID: try container.decodeIfPresent(String.self, forKey: .adminID) ?? "",
            canAssign: try container.decodeIfPresent(Bool.self, forKey: .canAssign),
            canReassign: try container.decodeIfPresent(Bool.self, forKey: .canReassign),
            canUnassign: try container.decodeIfPresent(Bool.self, forKey: .canUnassign),
            canRevoke: try container.decodeIfPresent(Bool.self, forKey: .canRevoke)
        )
    }

    /// A signed-in member who is not an administrator: may bind unassigned codes only.
    public static var member: Self {
        .init(
            isAdmin: false,
            adminID: "",
            canAssign: true,
            canReassign: false,
            canUnassign: false,
            canRevoke: false
        )
    }

    /// An administrator, who may assign, reassign, unassign, and revoke.
    public static func admin(id adminID: String) -> Self {
        .init(isAdmin: true, adminID: adminID)
    }
}
