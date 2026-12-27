
public enum RelationUpdate: Codable, Hashable, Equatable {
    /// Why do we need explicit coding keys when they match what would be synthesized?

    case automatic(NotificationFrequency)
    case manual(NotificationFrequency)
    case blocked(Bool)
}
