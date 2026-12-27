import Foundation
import StrongContractClient

// MARK: - Members and author visibility

/// POST because the member id travels in the body.
public typealias MemberProfileRequest = Request<MemberIdPayload, MemberProfile>
extension MemberProfileRequest {
    public static var memberProfile: Self { .init(method: .post) }
}
