import Foundation

public struct ImportancesUpdate: Codable {
    public let importances: [ContextRawValue: Question.Importance]
    public let questionID: UUID
    public let createdAt: Date

    public init(importances: [ContextRawValue: Question.Importance], questionID: UUID, createdAt: Date) {
        self.importances = importances
        self.questionID = questionID
        self.createdAt = createdAt
    }
}
