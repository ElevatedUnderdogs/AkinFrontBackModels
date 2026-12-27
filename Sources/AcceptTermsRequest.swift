import Foundation

// MARK: - Terms Acceptance Logging Payload

public struct AcceptTermsRequest: Codable, Equatable, Hashable {
    public let acceptedAt: Date
    public let deviceInfo: String?
    public let source: String?  // "ios", "android", "web"

    public init(
        acceptedAt: Date,
        deviceInfo: String?,
        source: String?
    ) {
        self.acceptedAt = acceptedAt
        self.deviceInfo = deviceInfo
        self.source = source
    }
}
