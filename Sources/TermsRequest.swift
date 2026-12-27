import Foundation
import StrongContractClient

public typealias TermsRequest = Request<Empty, TermsOfService>
extension TermsRequest {
    /// Gets the terms and conditions of using the app.
    public static var latestTerms: Self {
        .init(method: .get)
    }
}
