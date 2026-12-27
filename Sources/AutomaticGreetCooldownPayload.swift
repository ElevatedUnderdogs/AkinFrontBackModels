import Foundation

// MARK: - GOAL_LOOP20 items S-C9 and S-C10. The member's own automatic greet cooldown.

public struct AutomaticGreetCooldownPayload: Codable, Hashable, Equatable {

    /// The choice the member made. `useDefault` clears their own value and returns them to
    /// whatever the server's default currently is.
    public let choice: AutomaticGreetCooldownChoice

    public init(choice: AutomaticGreetCooldownChoice) {
        self.choice = choice
    }
}
