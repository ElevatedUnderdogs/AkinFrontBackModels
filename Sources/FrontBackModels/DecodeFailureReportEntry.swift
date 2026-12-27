import Foundation

/// One stored decode failure, as an operator reads it back.
public struct DecodeFailureReportEntry: Codable, Hashable, Sendable {
    public let id: UUID
    public let createdAt: Date?
    public let endpoint: String
    public let codingKey: String?
    public let expectedType: String
    public let appBuild: String
    public let excerpt: String
    public let bodyBytes: Int

    public init(
        id: UUID,
        createdAt: Date?,
        endpoint: String,
        codingKey: String?,
        expectedType: String,
        appBuild: String,
        excerpt: String,
        bodyBytes: Int
    ) {
        self.id = id
        self.createdAt = createdAt
        self.endpoint = endpoint
        self.codingKey = codingKey
        self.expectedType = expectedType
        self.appBuild = appBuild
        self.excerpt = excerpt
        self.bodyBytes = bodyBytes
    }
}
