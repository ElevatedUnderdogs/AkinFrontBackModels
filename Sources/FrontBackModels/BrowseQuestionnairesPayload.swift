import Foundation

/// - Parameters:
///   - page: 1 based page. Defaults to 1.
///   - per: Page size, 1 to 100. Defaults to 20.
///   - includeSwitchedOff: True to include contexts the member turned off.
public struct BrowseQuestionnairesPayload: Codable, Hashable, Sendable {
    public let page: Int?
    public let per: Int?
    public let includeSwitchedOff: Bool?

    public init(page: Int? = nil, per: Int? = nil, includeSwitchedOff: Bool? = nil) {
        self.page = page
        self.per = per
        self.includeSwitchedOff = includeSwitchedOff
    }
}
