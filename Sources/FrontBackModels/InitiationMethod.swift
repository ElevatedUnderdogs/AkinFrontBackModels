import Foundation

public enum InitiationMethod: Equatable, Hashable, Codable {

    /// The user that manually initiated the greet.
    case manual(userID: UUID)
    /// The user id of the user whose location update triggered the automatic greet.
    case automatic(userID: UUID)

    case devForced

    case unknown
}
