import Foundation
import StrongContractClient

public typealias UpdateUserSettingsRequest = Request<Settings, StandardPostResponse>
extension UpdateUserSettingsRequest {
    /// Update this user's settings, different from midGreet settings.
    public static var updateUserSettings: Self {
        .init(method: .put)
    }
}
