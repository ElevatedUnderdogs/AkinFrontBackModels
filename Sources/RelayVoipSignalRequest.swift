import Foundation
import StrongContractClient

// MARK: - WebRTC signalling relay

/// Endpoint the client uses to relay a single Web Real Time
/// Communication (WebRTC) signalling message (Session
/// Description Protocol offer/answer or Interactive
/// Connectivity Establishment candidate) to the other
/// participant in the Greet.  The server does no
/// interpretation — it simply looks up the other user and
/// forwards the payload over its WebSocket, wrapped as
/// ``SocketPayload/voipSignal(_:)``.
public typealias RelayVoipSignalRequest = Request<VoipSignalPayload, StandardPostResponse>
extension RelayVoipSignalRequest {

    /// Posts a single WebRTC signalling message so the server
    /// can forward it to the other Greet participant.
    public static var relayVoipSignal: Self {
        .init(method: .post)
    }
}
