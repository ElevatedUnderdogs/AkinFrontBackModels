import Foundation
import StrongContractClient

/// Send a Refresh token in the body, get an access token in the response.
public typealias RefreshTokenRequest = Request<RefreshTokenRequestPayload, LoginResponse>
extension RefreshTokenRequest {

    /// Issues a new access token when the current one expires.
    public static var refreshToken: Self {
        .init(method: .post)
    }
}
