import Foundation

/// What a member types when they create a context.
public struct CreateMemberContextPayload: Codable, Hashable, Equatable, Sendable {

    /// The display name as typed. Normalisation and the deduplicating join both
    /// happen on the server, which is where uniqueness is enforced.
    public let name: String

    public init(name: String) {
        self.name = name
    }
}
