import Foundation

/// What the server holds for this member, and what the default currently is.
///
/// The default is sent DOWN rather than compiled into the row, because item S-C12 makes it tunable
/// without an app release, and a row that printed a compiled number while the server used another
/// would be lying to the member about the thing they are being asked to change.
public struct AutomaticGreetCooldownSettings: Codable, Hashable, Equatable, Sendable {

    /// The member's own choice, or nil when they have made none.
    public let chosenSeconds: TimeInterval?

    /// What `useDefault` currently means, in seconds.
    public let defaultSeconds: TimeInterval

    /// Why this member is getting no automatic introductions AT ALL right now, in a sentence they
    /// would recognise, or nil when nothing about them is stopping it.
    ///
    /// GOAL_LOOP20 item S-C14. It travels with the cooldown settings rather than on a call of its
    /// own, because the screen that asks for one is the screen that should show the other: a member
    /// looking at the Auto greets panel is already asking whether they are being introduced.
    ///
    /// Defaulted in the initialiser so an older server that does not send it decodes, and the row
    /// then simply says nothing extra rather than failing to load.
    public let memberLevelReason: String?

    public init(
        chosenSeconds: TimeInterval?,
        defaultSeconds: TimeInterval,
        memberLevelReason: String? = nil
    ) {
        self.chosenSeconds = chosenSeconds
        self.defaultSeconds = defaultSeconds
        self.memberLevelReason = memberLevelReason
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        chosenSeconds = try container.decodeIfPresent(TimeInterval.self, forKey: .chosenSeconds)
        defaultSeconds = try container.decode(TimeInterval.self, forKey: .defaultSeconds)
        memberLevelReason = try container.decodeIfPresent(String.self, forKey: .memberLevelReason)
    }

    public var choice: AutomaticGreetCooldownChoice {
        AutomaticGreetCooldownChoice.matching(seconds: chosenSeconds)
    }

    /// The default expressed as the choice a member would recognise, for the row's "the default is"
    /// line. Falls back to naming the raw hours when a tuned value matches no named choice.
    public var defaultTitle: String {
        let nearest = AutomaticGreetCooldownChoice.matching(seconds: defaultSeconds)
        if nearest.seconds == defaultSeconds { return nearest.title }
        let hours = Int((defaultSeconds / 3600).rounded())
        return hours == 1 ? "1 hour" : "\(hours) hours"
    }
}
