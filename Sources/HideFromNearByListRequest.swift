import Foundation
import StrongContractClient

public typealias HideFromNearByListRequest = Request<HideUpdatePayload, StandardPostResponse>
extension HideFromNearByListRequest {
    /// Disables greet. Makes it so that this user doesn't show up as a greet
    /// option when there are more than one potential meetup options.
    public static var hideUpdate: Self {
        .init(method: .post)
    }
}
