import Foundation
import StrongContractClient

/// Operator only.
public typealias DecodeFailureReportsRequest = Request<Empty, [DecodeFailureReportEntry]>
extension DecodeFailureReportsRequest {
    public static var decodeFailureReports: Self { .init(method: .get) }
}
