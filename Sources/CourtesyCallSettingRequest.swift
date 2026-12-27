import Foundation
import StrongContractClient

public typealias CourtesyCallSettingRequest = Request<AllowsCourtesyCall, StandardPostResponse>
extension CourtesyCallSettingRequest {
    /// For the two person greet, sometimes a push notification might not be loud enough or
    /// prominent enough.
    /// To avoid missing opportunities, this request is provided for people to opt in or out of a
    /// courtesy call when a
    /// meetup is initiated.
    public static var updateCourtesyCallSetting: Self {
        .init(method: .post)
    }
}
