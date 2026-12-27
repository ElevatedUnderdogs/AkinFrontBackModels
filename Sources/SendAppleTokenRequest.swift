import Foundation
import StrongContractClient

public typealias SendAppleTokenRequest = Request<AppleAuthorization, LoginResponse>
extension SendAppleTokenRequest {
    /// Add a display image.
    public static var sendAppleAuthID: Self {
        .init(method: .post)
    }
}
