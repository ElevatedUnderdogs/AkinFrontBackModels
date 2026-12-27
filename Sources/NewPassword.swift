import Foundation
import StrongContractClient

public typealias NewPassword = Request<String, StandardPostResponse>

extension NewPassword {
    public static var newPassword: Self {
        .init(method: .post)
    }
}
