import Foundation

/// Payload for initiating a VoIP call to another user during a greet.
public struct InitiateVoipCallPayload: Codable, Equatable, Hashable {

    /// The greet in which this call is being placed.
    public let greetID: UUID

    /// The type of call being initiated.
    public let callType: CallType

    public init(greetID: UUID, callType: CallType) {
        self.greetID = greetID
        self.callType = callType
    }
}
