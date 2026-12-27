public struct QuestionsSpecifications: Codable {
    public let searchText: String?
    public let type: Question.Category.RawValue
    public let page: Int?
    public let context: Context.RawValue

    /// Specifies if this user has marked the question to be required for the given context.
    /// This means that in order for another user to be considered compatile, they must answer
    /// questions marked as required.  
    public let required: Bool


    /// <#Description#>
    /// - Parameters:
    ///   - searchText: <#searchText description#>
    ///   - type: <#type description#>
    ///   - page: <#page description#>
    ///   - context: The context for which questions are popularly answered, or
    ///    popularly important, there will be an algorithm for this.
    ///   - required: <#required description#>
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
