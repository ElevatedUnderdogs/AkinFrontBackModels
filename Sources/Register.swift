import Foundation
import StrongContractClient

public typealias Register = Request<User.SignUp, RegisterResponse>
extension Register {

    /// Registers a new user.
    public static var register: Self {
        .init(method: .post)
    }
}
