import Foundation
import StrongContractClient

public typealias AcceptTermsRequestType = Request<AcceptTermsRequest, StandardPostResponse>

extension AcceptTermsRequestType {
    /// Post a new acceptance of the current Terms version.
    public static var acceptTerms: Self {
        .init(method: .post)
    }
}
