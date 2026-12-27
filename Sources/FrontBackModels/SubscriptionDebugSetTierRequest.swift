import Foundation
import StrongContractClient

// MARK: - Subscription debug (non production deployments only)

public typealias SubscriptionDebugSetTierRequest = Request<SubscriptionDebugSetTierPayload, StandardPostResponse>
extension SubscriptionDebugSetTierRequest {
    public static var subscriptionDebugSetTier: Self { .init(method: .post) }
}
