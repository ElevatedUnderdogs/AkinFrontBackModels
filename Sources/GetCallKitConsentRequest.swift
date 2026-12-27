import Foundation
import StrongContractClient

public typealias GetCallKitConsentRequest = Request<Empty, CallKitConsentResponse>
extension GetCallKitConsentRequest {

    /// Fetches the user's current CallKit consent state from the server.
    public static var getCallKitConsent: Self {
        .init(method: .get)
    }
}
