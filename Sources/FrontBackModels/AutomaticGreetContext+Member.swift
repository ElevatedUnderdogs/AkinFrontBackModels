import Foundation

extension AutomaticGreetContext {
    public struct Member: Equatable, Sendable {

        public let id: UUID
        public let automaticGreetsEnabled: Bool
        public let isHiddenFromNearby: Bool
        public let isEmailVerified: Bool
        /// Whether a notification could actually reach them: at least one device or PushKit
        /// token. An introduction nobody can be told about is not an introduction.
        public let isReachable: Bool

        /// Whether a MODERATOR has confirmed a flag against their profile. A flag another member
        /// raised and nobody has looked at does not count, which is why the name says confirmed.
        public let hasConfirmedModerationFlag: Bool

        /// The moment their own busy pause lapses, or nil when they are not paused. Set for both
        /// members when a greet ends, so somebody who has just agreed to meet is not offered a
        /// second meetup on the walk over.
        public let busyUntil: Date?

        /// Whether the moment falls inside the hours they said they are open to meeting. Their
        /// stated availability, not their observed activity: the app does not infer this.
        public let isWithinStatedAvailability: Bool

        /// How many automatic greets this member has received inside the cap's window, from
        /// anybody. The crowded room rule reads this.
        public let automaticGreetsInWindow: Int

        /// The cooldown this member chose for themselves, in seconds, or nil to use the policy
        /// default. Item S-C9 builds the control that sets it and item S-C10 persists it.
        public let chosenCooldownSeconds: TimeInterval?

        public init(
            id: UUID,
            automaticGreetsEnabled: Bool,
            isHiddenFromNearby: Bool,
            isEmailVerified: Bool,
            isReachable: Bool,
            hasConfirmedModerationFlag: Bool,
            busyUntil: Date?,
            isWithinStatedAvailability: Bool,
            automaticGreetsInWindow: Int,
            chosenCooldownSeconds: TimeInterval?
        ) {
            self.id = id
            self.automaticGreetsEnabled = automaticGreetsEnabled
            self.isHiddenFromNearby = isHiddenFromNearby
            self.isEmailVerified = isEmailVerified
            self.isReachable = isReachable
            self.hasConfirmedModerationFlag = hasConfirmedModerationFlag
            self.busyUntil = busyUntil
            self.isWithinStatedAvailability = isWithinStatedAvailability
            self.automaticGreetsInWindow = automaticGreetsInWindow
            self.chosenCooldownSeconds = chosenCooldownSeconds
        }

        /// The same member with their automatic greet count filled in.
        ///
        /// A `Member` is built from a user record and a count needs a database, so the two are
        /// separate steps and this is the second one. GOAL_LOOP20 Phase S-G: it exists for both
        /// members now, where the count used to be gathered for the scanner alone.
        public func withVolume(_ count: Int) -> Member {
            Member(
                id: id,
                automaticGreetsEnabled: automaticGreetsEnabled,
                isHiddenFromNearby: isHiddenFromNearby,
                isEmailVerified: isEmailVerified,
                isReachable: isReachable,
                hasConfirmedModerationFlag: hasConfirmedModerationFlag,
                busyUntil: busyUntil,
                isWithinStatedAvailability: isWithinStatedAvailability,
                automaticGreetsInWindow: count,
                chosenCooldownSeconds: chosenCooldownSeconds
            )
        }
    }
}
