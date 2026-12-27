import Foundation
import StrongContractClient

public typealias SendMakeRequest = Request<DeviceDescription, StandardPostResponse>
extension SendMakeRequest {
    /// Sends the phone information for documentation to learn about user research.
    public static var sendMake: Self {
        .init(method: .post)
    }
}
