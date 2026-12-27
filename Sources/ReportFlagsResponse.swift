import Foundation

// Response model for `reportFlags(_:question:)`, `reportFlags(_:response:for:)`,
// `reportFlags(_:picURL:userID:)` API calls
public struct ReportFlagsResponse: Codable {
    public var success: Bool
    public var flaggedCount: Int?

    public init(success: Bool, flaggedCount: Int? = nil) {
        self.success = success
        self.flaggedCount = flaggedCount
    }
}
