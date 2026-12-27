import Foundation

public struct GreetActionPayload: Equatable, Codable, Hashable {
    public let greetAction: GreetAction
    public let greetID: UUID

    public init(greetAction: GreetAction, greetID: UUID) {
        self.greetAction = greetAction
        self.greetID = greetID
    }
}
