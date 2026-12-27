
/// Switching one reason on or off.
public struct SetSubscribeNotificationPreferencePayload: Codable, Hashable, Equatable, Sendable {

    public let reason: NotificationReason
    public let isEnabled: Bool

    public init(reason: NotificationReason, isEnabled: Bool) {
        self.reason = reason
        self.isEnabled = isEnabled
    }
}
