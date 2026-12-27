import Foundation
import StrongContractClient

public typealias InitiateVoipCallRequest = Request<InitiateVoipCallPayload, StandardPostResponse>
extension InitiateVoipCallRequest {

    /// Asks the server to send a VoIP push to the other participant
    /// in the greet, triggering their phone to ring.
    public static var initiateVoipCall: Self {
        .init(method: .post)
    }
}
