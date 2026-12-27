import Foundation

extension AutomaticGreetSuppression {
    /// Why do we need explicit coding keys when they match what would be synthesized?
    /// In order to give them CaseIterable conformance for schema generators to list every case.
    /// Schema generator: https://github.com/ElevatedUnderdogs/DecodableSchema
    enum CodingKeys: String, CodingKey, CaseIterable {
        case pairCooldown, memberCapReached, alreadyInAGreet, pendingGreetUnanswered, alreadyMet,
            busy, automaticGreetsOff, hiddenFromNearby, blocked, unreachable, unverified,
            moderationFlagged, frozenByAnotherMember, outsideStatedAvailability, noVenueBetweenThem,
            unavailableToYou
    }
}
