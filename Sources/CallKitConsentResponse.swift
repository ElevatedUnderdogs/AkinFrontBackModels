import Foundation

/// The server's response after updating or fetching CallKit consent.
public struct CallKitConsentResponse: Codable, Equatable, Hashable {

    /// Whether the user currently has CallKit consent granted.
    public let hasGrantedCallKitConsent: Bool

    /// Server timestamp of when consent was last changed, if ever.
    public let consentUpdatedAt: Date?

    public init(
        hasGrantedCallKitConsent: Bool,
        consentUpdatedAt: Date?
    ) {
        self.hasGrantedCallKitConsent = hasGrantedCallKitConsent
        self.consentUpdatedAt = consentUpdatedAt
    }
}
