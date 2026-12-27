import Foundation

public struct TokenResponse: Codable, Hashable, Equatable {
    public let token: String
    public let expiration: Date

    public init(token: String, expiration: Date) {
        self.token = token
        self.expiration = expiration.randomEarlierDate
    }
}
