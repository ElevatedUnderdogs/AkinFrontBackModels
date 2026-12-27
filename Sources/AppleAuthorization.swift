import Foundation

public struct AppleAuthorization: Hashable, Equatable, Codable {

    public var userID: String
    /// This is only provided on the first attempt.
    public var email: String?
    /// This is only provided on the first attempt.
    public var firstName: String
    public var lastName: String
    public var identityToken: String

    public init(userID: String, email: String?, firstName: String, lastName: String, identityTokenString: String) {
        self.userID = userID
        self.email = email
        self.firstName = firstName
        self.lastName = lastName
        self.identityToken = identityTokenString
    }
}
