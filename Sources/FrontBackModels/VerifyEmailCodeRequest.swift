import Foundation
import StrongContractClient

// MARK: - Email verification

public typealias VerifyEmailCodeRequest = Request<VerifyEmailCodePayload, StandardPostResponse>
extension VerifyEmailCodeRequest {
    public static var verifyEmailCode: Self { .init(method: .post, assertHasAccessToken: false) }
}
