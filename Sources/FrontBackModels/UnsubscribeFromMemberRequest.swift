import Foundation
import StrongContractClient

public typealias UnsubscribeFromMemberRequest = Request<MemberIdPayload, StandardPostResponse>
extension UnsubscribeFromMemberRequest {
    public static var unsubscribeFromMember: Self { .init(method: .delete) }
}
