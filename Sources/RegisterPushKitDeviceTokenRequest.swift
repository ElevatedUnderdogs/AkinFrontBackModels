import Foundation
import StrongContractClient

public typealias RegisterPushKitDeviceTokenRequest = Request<DeviceTokenPayload, StandardPostResponse>
extension RegisterPushKitDeviceTokenRequest {
    /// Registers push kit device token.
    public static var registerPushKitDeviceToken: Self {
        .init(method: .post)
    }
}
