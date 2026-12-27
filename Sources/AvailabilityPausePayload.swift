import Foundation

/// Raise or clear the caller's own availability pause, the status that tells
/// everyone else "I am busy, do not send me a new meet up yet".
public struct AvailabilityPausePayload: Codable, Hashable, Equatable, Sendable {

    /// `true` raises the pause, `false` clears it.
    public let engage: Bool

    /// How long to hold it, in seconds. `nil` takes the server's own default,
    /// which is the normal case: the app raises this automatically when a greet
    /// flow ends and has no opinion about the duration.
    public let seconds: Int?

    public init(engage: Bool, seconds: Int? = nil) {
        self.engage = engage
        self.seconds = seconds
    }
}
