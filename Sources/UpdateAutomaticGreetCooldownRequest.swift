import Foundation
import StrongContractClient

public typealias UpdateAutomaticGreetCooldownRequest =
    Request<AutomaticGreetCooldownPayload, AutomaticGreetCooldownSettings>

extension UpdateAutomaticGreetCooldownRequest {
    /// Sets how long this member waits between automatic introductions, and answers with what the
    /// server now holds plus what the default currently is.
    ///
    /// It answers with the settings rather than with a bare success, because the row has to show
    /// the current value and state the default, and a client that had to make a second call to
    /// learn either could render a value the server does not hold.
    public static var updateAutomaticGreetCooldown: Self {
        .init(method: .post)
    }
}
