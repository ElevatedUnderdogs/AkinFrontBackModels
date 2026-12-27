import Foundation
import StrongContractClient

public typealias UserSettingsRequest = Request<Empty, Settings>
extension UserSettingsRequest {
    /// Gets the user's Settings information.
    public static var getUserInformation: Self {
        .init(method: .get)
    }
}
