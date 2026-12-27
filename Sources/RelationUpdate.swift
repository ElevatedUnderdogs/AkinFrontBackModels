import Foundation

public enum RelationUpdate: Codable, Hashable, Equatable {
    case automatic(NotificationFrequency)
    case manual(NotificationFrequency)
    case blocked(Bool)
}
