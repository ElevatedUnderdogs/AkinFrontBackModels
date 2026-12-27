import Foundation
import StrongContractClient

public typealias UpdateEmailRequest = Request<CredentialUpdate, StandardPostResponse>
extension UpdateEmailRequest {
    /// For a user to update/change their email address.
    public static var updateEmail: Self {
        .init(method: .put)
    }
}
