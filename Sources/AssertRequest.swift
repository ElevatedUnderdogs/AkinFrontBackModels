import Foundation
import StrongContractClient

public typealias AssertRequest = Request<Assertion, StandardPostResponse>
extension AssertRequest {
    /// I believe this was added to update the server side with issues.
    public static var assert: Self {
        .init(method: .post)
    }
}
