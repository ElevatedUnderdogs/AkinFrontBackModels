import Foundation

/// This is provided from the client side before the cloudflare image id is available, that is why there
///  is also ImageInfo for when the cloudflareurl is available.
public struct ImageMetadata: Codable, Hashable, Equatable {
    public let width: Double
    public let height: Double
    public let format: String
    public let assessment: ModerationAssessment
    public let id: UUID

    public init(
        width: Double,
        height: Double,
        format: String,
        assessment: ModerationAssessment,
        id: UUID
    ) {
        self.width = width
        self.height = height
        self.format = format
        self.assessment = assessment
        self.id = id
    }
}
