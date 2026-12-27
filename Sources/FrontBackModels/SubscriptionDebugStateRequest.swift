import Foundation
import StrongContractClient

/// POST because the user id travels in the body.
public typealias SubscriptionDebugStateRequest = Request<SubscriptionDebugStatePayload, [SubscriptionDebugStateEntry]>
extension SubscriptionDebugStateRequest {
    public static var subscriptionDebugState: Self { .init(method: .post) }
}
