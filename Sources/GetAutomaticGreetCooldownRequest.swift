import Foundation
import StrongContractClient

public typealias GetAutomaticGreetCooldownRequest =
    Request<Empty, AutomaticGreetCooldownSettings>

extension GetAutomaticGreetCooldownRequest {
    /// Reads this member's cooldown and the current server default.
    public static var automaticGreetCooldown: Self {
        .init(method: .get)
    }
}
