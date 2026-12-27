import Foundation
import StrongContractClient

public typealias RegisterDeviceTokenRequest = Request<DeviceTokenPayload, StandardPostResponse>
extension RegisterDeviceTokenRequest {
    /// Sends the device token to the server.
    public static var registerDeviceToken: Self {
        .init(method: .post)
    }
}
