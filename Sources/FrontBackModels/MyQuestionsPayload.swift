import Foundation

/// - Parameters:
///   - page: 1 based page. Nil answers the whole list.
///   - per: Page size, 1 to 100. Defaults to 20.
public struct MyQuestionsPayload: Codable, Hashable, Sendable {
    public let page: Int?
    public let per: Int?

    public init(page: Int? = nil, per: Int? = nil) {
        self.page = page
        self.per = per
    }
}
