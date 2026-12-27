import Foundation

// Response model for `add(response:questionID:)` API call
public struct AddResponseResponse: Codable {
    public var success: Bool
    public var responseId: UUID?

    public init(success: Bool, responseId: UUID? = nil) {
        self.success = success
        self.responseId = responseId
    }
}
