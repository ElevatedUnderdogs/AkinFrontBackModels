import Foundation

public struct ClientGreetingSettings: Codable, Equatable, Hashable {
    public var greetedUser: GreetedUser
    public var initiatedTime: Date
    public var meetTime: Date?

    public init(greetedUser: GreetedUser, initiatedTime: Date, meetTime: Date? = nil) {
        self.greetedUser = greetedUser
        self.initiatedTime = initiatedTime
        self.meetTime = meetTime
    }
}
