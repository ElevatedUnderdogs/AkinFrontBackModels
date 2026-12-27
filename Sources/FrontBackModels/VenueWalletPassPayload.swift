import Foundation

// MARK: - Venue Wallet pass

/// What the App Clip's "Add to Apple Wallet" button sends to get a signed pass
/// for one venue's code.
/// - Parameters:
///   - venueName: The venue's name, printed on the pass.
///   - referralURL: The code's https join link, which the pass's QR code opens.
///   - holderName: The staff member's name, when they gave one.
public struct VenueWalletPassPayload: Codable, Hashable, Sendable {
    public let venueName: String
    public let referralURL: String
    public let holderName: String?

    public init(venueName: String, referralURL: String, holderName: String? = nil) {
        self.venueName = venueName
        self.referralURL = referralURL
        self.holderName = holderName
    }
}
