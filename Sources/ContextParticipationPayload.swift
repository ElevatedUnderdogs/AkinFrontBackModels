import Foundation

/// Turning one context on or off.
public struct ContextParticipationPayload: Codable, Hashable, Equatable, Sendable {

    public let contextId: UUID

    /// `true` to take part in the context, `false` to withdraw from it.
    public let isParticipating: Bool

    public init(contextId: UUID, isParticipating: Bool) {
        self.contextId = contextId
        self.isParticipating = isParticipating
    }
}
