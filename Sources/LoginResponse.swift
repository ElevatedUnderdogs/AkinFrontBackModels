import Foundation

// Response model for `login(email:password:)` API call
public struct LoginResponse: Codable {
    public var success: Bool
    public var user: User
    public var authToken: TokenResponse
    public var refreshToken: TokenResponse

    public init(success: Bool, user: User, authToken: TokenResponse, refreshToken: TokenResponse) {
        self.success = success
        self.user = user
        self.authToken = authToken
        self.refreshToken = refreshToken
    }
}
