import Foundation
import StrongContractClient

// MARK: - Subscriptions

public typealias MemberSubscriptionsRequest = Request<Empty, [SubscriptionListEntry]>
extension MemberSubscriptionsRequest {
    public static var memberSubscriptions: Self { .init(method: .get) }
}
