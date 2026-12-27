import Foundation

/// Google's autocomplete answer. Google leaves `suggestions` out when there are none.
public struct VenueAutocompleteResponse: Codable, Hashable, Sendable {

    public let suggestions: [Suggestion]?

    public init(suggestions: [Suggestion]?) {
        self.suggestions = suggestions
    }
}
