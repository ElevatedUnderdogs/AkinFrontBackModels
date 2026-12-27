import Foundation

public struct UserInformation: Codable {
    public var id: UUID
    public var name: String
    public var email: String
    public var profileImageUrl: String?
    public var bio: String?

    public init(id: UUID, name: String, email: String, profileImageUrl: String? = nil, bio: String? = nil) {
        self.id = id
        self.name = name
        self.email = email
        self.profileImageUrl = profileImageUrl
        self.bio = bio
    }
}
