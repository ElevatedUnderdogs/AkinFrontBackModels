import Foundation

// Assuming a response model for the commented-out `register(basicInfo:)` URL creation function
public struct RegisterBasicInfoResponse: Codable {
    public var success: Bool
    public var userId: UUID?
    public var message: String?

    public init(success: Bool, userId: UUID? = nil, message: String? = nil) {
        self.success = success
        self.userId = userId
        self.message = message
    }
}
