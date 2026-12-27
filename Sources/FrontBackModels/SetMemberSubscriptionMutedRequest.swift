import Foundation
import StrongContractClient

public typealias SetMemberSubscriptionMutedRequest = Request<SetMemberSubscriptionMutedPayload, StandardPostResponse>
extension SetMemberSubscriptionMutedRequest {
    public static var setMemberSubscriptionMuted: Self { .init(method: .put) }
}
