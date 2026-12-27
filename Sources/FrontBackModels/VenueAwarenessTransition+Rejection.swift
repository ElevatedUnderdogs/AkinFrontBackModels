import Foundation

extension VenueAwarenessTransition {
    /// Why a transition is not allowed, in words a person reading a log can act on.
    public struct Rejection: Error, Equatable, Sendable, CustomStringConvertible {

        /// The state the venue was in when the transition was attempted.
        public let from: VenueAwarenessState

        /// The state the transition tried to reach.
        public let to: VenueAwarenessState  // swiftlint:disable:this identifier_name

        /// Why the pair is not allowed, in words a person reading a log can act on.
        public let reason: String

        // swiftlint:disable:next identifier_name
        public init(from: VenueAwarenessState, to: VenueAwarenessState, reason: String) {
            self.from = from
            self.to = to
            self.reason = reason
        }

        /// The rejection said in one line, for a log a person has to read.
        public var description: String {
            "A venue in \(from.rawValue) cannot move to \(to.rawValue). \(reason)"
        }
    }
}
