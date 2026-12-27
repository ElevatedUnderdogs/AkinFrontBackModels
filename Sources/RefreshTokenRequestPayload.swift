import Foundation

/// Helper struct for decoding the refresh token from the body
/// Used to request a new access token
public struct RefreshTokenRequestPayload: Codable {
    public let refreshToken: String

    public init(refreshToken: String) {
        self.refreshToken = refreshToken
    }
}
