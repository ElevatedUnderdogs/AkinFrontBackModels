import Foundation

// MARK: - Autocomplete

/// - Parameters:
///   - input: What the member typed.
///   - sessionToken: Google bills an autocomplete session as one unit only when this travels
///     with every request of the session.
///   - locationBias: Google's `locationBias`, for example a `rectangle` with `low` and `high`.
///   - includedPrimaryTypes: Google place types to restrict the suggestions to.
public struct VenueAutocompletePayload: Codable, Hashable, Sendable {
    public let input: String
    public let sessionToken: String?
    public let locationBias: [String: [String: [String: Double]]]?
    public let includedPrimaryTypes: [String]?

    public init(
        input: String,
        sessionToken: String? = nil,
        locationBias: [String: [String: [String: Double]]]? = nil,
        includedPrimaryTypes: [String]? = nil
    ) {
        self.input = input
        self.sessionToken = sessionToken
        self.locationBias = locationBias
        self.includedPrimaryTypes = includedPrimaryTypes
    }
}
