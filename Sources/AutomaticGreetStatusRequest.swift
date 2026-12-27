import Foundation
import StrongContractClient

public typealias AutomaticGreetStatusRequest =
    Request<AutomaticGreetStatusPayload, AutomaticGreetStatus>

extension AutomaticGreetStatusRequest {
    /// Why this member is not being introduced to that one right now, by name.
    ///
    /// The same verdict the scanner acts on, computed by the same function, rather than a second
    /// explanation that could drift from the rule it explains.
    public static var automaticGreetStatus: Self {
        .init(method: .post)
    }
}
