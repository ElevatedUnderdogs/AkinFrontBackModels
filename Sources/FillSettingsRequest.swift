import Foundation
import StrongContractClient

public typealias FillSettingsRequest = Request<Empty, Settings>
extension FillSettingsRequest {

    public static var fillSettings: Self {
        .init(method: .get)
    }
}
