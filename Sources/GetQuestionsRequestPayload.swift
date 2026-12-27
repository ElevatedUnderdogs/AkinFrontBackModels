import Foundation

public struct GetQuestionsRequestPayload: Codable {
    public let specs: [QuestionsSpecifications]
    public let isFirst: Bool
    public let page: Int
    public let limit: Int

    public init(
        specs: [QuestionsSpecifications] = [],
        isFirst: Bool = false,
        page: Int = 1,
        limit: Int = 20
    ) {
        self.specs = specs
        self.isFirst = isFirst
        self.page = page
        self.limit = limit
    }
}
