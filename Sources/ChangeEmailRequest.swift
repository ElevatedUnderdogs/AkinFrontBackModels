import Foundation
import StrongContractClient

public typealias ChangeEmailRequest = Request<EmailChange, StandardPostResponse>
extension ChangeEmailRequest {
    /// Used to reset the email.
    public static var changeEmail: Self {
        .init(method: .post)
    }
}
