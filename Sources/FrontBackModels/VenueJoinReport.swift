import Foundation

/// The venue generating a code of their own, from inside the clip.
public struct VenueJoinReport: Codable, Equatable, Sendable {

    /// Ties this join back to the card that produced the code.
    public let clientCorrelationIdentifier: String

    /// The name the person at the venue put on their own code.
    public let referrerName: String

    public init(clientCorrelationIdentifier: String, referrerName: String) {
        self.clientCorrelationIdentifier = clientCorrelationIdentifier
        self.referrerName = referrerName
    }
}
