import Foundation

public struct QuestionsSpecifications: Codable {
    public let searchText: String?
    public let type: Question.Category.RawValue
    public let page: Int?
    public let context: Context.RawValue

    /// Specifies if this user has marked the question to be required for the given context.
    /// This means that in order for another user to be considered compatile, they must answer
    /// questions marked as required.
    public let required: Bool

    /// - Parameters:
    ///   - searchText: optional text to filter questions by.
    ///   - type: the question category to list.
    ///   - page: optional page number.
    ///   - context: The context for which questions are popularly answered, or
    ///    popularly important, there will be an algorithm for this.
    ///   - required: whether the question is required for the given context.
    public init(
        searchText: String? = nil,
        type: Question.Category.RawValue,
        page: Int? = nil,
        context: Context.RawValue,
        required: Bool
    ) {
        self.searchText = searchText
        self.type = type
        self.page = page
        self.context = context
        self.required = required
    }
}
