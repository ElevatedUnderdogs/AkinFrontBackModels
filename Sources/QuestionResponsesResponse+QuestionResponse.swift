import Foundation

extension QuestionResponsesResponse {
    public struct QuestionResponse: Codable {
        public var id: UUID
        public var text: String
        public var selected: Bool
    }
}
