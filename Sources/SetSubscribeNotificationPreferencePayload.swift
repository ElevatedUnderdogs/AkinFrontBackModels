import Foundation

// swiftlint:disable type_name
/// Switching one reason on or off.
public struct SetSubscribeNotificationPreferencePayload: Codable, Hashable, Equatable, Sendable {
// swiftlint:enable type_name

    public let reason: NotificationReason
    public let isEnabled: Bool

    public init(reason: NotificationReason, isEnabled: Bool) {
        self.reason = reason
        self.isEnabled = isEnabled
    }
}
