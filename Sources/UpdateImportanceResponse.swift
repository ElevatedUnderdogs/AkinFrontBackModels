import Foundation

// Response model for `update(importance:for:questionID:)` API call
public struct UpdateImportanceResponse: Codable {
    public var success: Bool
    public var updatedImportance: Question.Importance?

    public init(success: Bool, updatedImportance: Question.Importance? = nil) {
        self.success = success
        self.updatedImportance = updatedImportance
    }
}
