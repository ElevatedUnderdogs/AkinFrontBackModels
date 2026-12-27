import Foundation

public struct SubmitFlagRequest: Codable {
    public let contentType: ModerationContentType
    public let contentID: UUID
    public let flagExplanation: FlagExplanation

    public init(
        contentType: ModerationContentType,
        contentID: UUID,
        flagExplanation: FlagExplanation
    ) {
        self.contentType = contentType
        self.contentID = contentID
        self.flagExplanation = flagExplanation
    }
}
