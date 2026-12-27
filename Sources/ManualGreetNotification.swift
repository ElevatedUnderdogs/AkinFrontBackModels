import Foundation

public struct ManualGreetNotification: Codable {

    public let notification: Greet.Notification
    public let status: ManualGreetStatus

    public init(notification: Greet.Notification, status: ManualGreetStatus) {
        self.notification = notification
        self.status = status
    }
}
