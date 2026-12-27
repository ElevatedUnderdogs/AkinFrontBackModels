import Foundation
import StrongContractClient

public typealias ReportFlagRequest = Request<SubmitFlagRequest, StandardPostResponse>

extension ReportFlagRequest {

    public static var reportFlags: Self {
        .init(method: .post)
    }
}
