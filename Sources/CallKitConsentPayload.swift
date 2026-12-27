import Foundation

// MARK: - CallKit Consent

/// The payload the client sends when the user grants or revokes CallKit consent.
public struct CallKitConsentPayload: Codable, Equatable, Hashable {

    /// `true` when the user opts in, `false` when they opt out.
    public let hasGrantedCallKitConsent: Bool

    public init(hasGrantedCallKitConsent: Bool) {
        self.hasGrantedCallKitConsent = hasGrantedCallKitConsent
    }
}
