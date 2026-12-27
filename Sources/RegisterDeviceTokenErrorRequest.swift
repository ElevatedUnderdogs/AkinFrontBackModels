import Foundation
import StrongContractClient

public typealias RegisterDeviceTokenErrorRequest = Request<Empty, StandardPostResponse>
extension RegisterDeviceTokenErrorRequest {
    /// Notifies the server of an error registering the device token.
    public static var registerDeviceTokenError: Self {
        .init(method: .post)
    }
}
