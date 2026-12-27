import Foundation
import StrongContractClient

// MARK: - Diagnostics

/// No token: a decode failure often happens on the call that would have signed the member in.
public typealias ReportDecodeFailureRequest = Request<DecodeFailureReport, StandardPostResponse>
extension ReportDecodeFailureRequest {
    public static var reportDecodeFailure: Self { .init(method: .post, assertHasAccessToken: false) }
}
