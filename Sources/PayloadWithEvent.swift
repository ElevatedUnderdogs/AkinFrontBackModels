import Foundation

/// Wraps any request payload so that it always includes a `GreetActionEvent`.
/// - Parameters:
///   - oldPayload: The previous payload you were already sending for this endpoint
///     (unchanged type).
///   - event: The `GreetActionEvent` describing the client action that caused this request.
/// - Usage:
///   ```swift
///   Request.login.taskit(
///       payload: PayloadWithEvent(oldPayload: LoginPayload(email: ..., password: ...),
///                                 event: .didTapLoginButton),
///       callback: { result in ... }
///   )
///   ```
public struct PayloadWithEvent<Payload: Codable>: Codable {
    public let oldPayload: Payload
    public let event: GreetLogEvent

    /// Creates a payload that augments the original body with a `GreetActionEvent`.
    /// - Parameters:
    ///   - oldPayload: The original payload (exact type you already used for this endpoint).
    ///   - event: The client-side action metadata (`GreetActionEvent`).
    public init(
        oldPayload: Payload,
        event: GreetLogEvent
    ) {
        self.oldPayload = oldPayload
        self.event = event
    }
}
