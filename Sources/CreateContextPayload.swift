import Foundation

public struct CreateContextPayload: Codable {
    public let name: String

    public init(name: String) {
        self.name = name
    }
}
