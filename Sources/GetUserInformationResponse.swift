import Foundation

// Response model for `getUserInformation` API call
public struct GetUserInformationResponse: Codable {
    public var user: UserInformation

    public init(user: UserInformation) {
        self.user = user
    }
}
