import Foundation
import StrongContractClient

public typealias UpdateCallKitConsentRequest = Request<CallKitConsentPayload, CallKitConsentResponse>
extension UpdateCallKitConsentRequest {

    /// Posts the user's CallKit consent decision so it persists
    /// across devices and survives app reinstalls.
    public static var updateCallKitConsent: Self {
        .init(method: .post)
    }
}
