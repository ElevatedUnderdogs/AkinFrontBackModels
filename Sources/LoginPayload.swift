import Foundation

public struct LoginPayload: Codable {

    /// Email does not need encryption.
    public let email: String

    /// The password is encrypted https to be sent in the body
    /// The password is stored encrypted as well.
    public let password: String

    public let termsPayload: AcceptTermsRequest

    public init(email: String, password: String, termsRequest: AcceptTermsRequest) {
        self.email = email
        self.password = password
        self.termsPayload = termsRequest
    }
}
