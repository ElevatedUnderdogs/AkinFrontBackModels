import Foundation

public struct QuestionImportance: Codable, Hashable, Sendable, Identifiable {

    public var id: UUID { questionId }
    public let questionId: UUID
    public let ownMean: Double
    public let raterCount: Int
    public let shrunk: Double

    public init(questionId: UUID, ownMean: Double, raterCount: Int, shrunk: Double) {
        self.questionId = questionId
        self.ownMean = ownMean
        self.raterCount = raterCount
        self.shrunk = shrunk
    }
}
