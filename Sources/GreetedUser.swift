import Foundation

public struct GreetedUser: Identifiable, Codable, Equatable, Hashable {
    public let id: UUID
    public var name: String
    public var profileImageURL: String
    public var isBlocked: Bool
    public var manualNotificationFrequency: NotificationFrequency
    public var automaticNotificationFrequency: NotificationFrequency
    /// 0.0 - 1.0 represents 100%.
    public var rating: Double?
    public var greetIDs: [UUID] = []
    public var metOnDate: Date?

    public init(
        id: UUID,
        name: String,
        profileImageURL: String,
        isBlocked: Bool = false,
        manualNotificationFrequency: NotificationFrequency = .unrestricted,
        automaticNotificationFrequency: NotificationFrequency = .unrestricted,
        rating: Double? = nil,
        greetIDs: [UUID] = [],
        metOnDate: Date? = nil
    ) {
        self.id = id
        self.name = name
        self.profileImageURL = profileImageURL
        self.isBlocked = isBlocked
        self.manualNotificationFrequency = manualNotificationFrequency
        self.automaticNotificationFrequency = automaticNotificationFrequency
        self.rating = rating
        self.greetIDs = greetIDs
        self.metOnDate = metOnDate
    }
}
