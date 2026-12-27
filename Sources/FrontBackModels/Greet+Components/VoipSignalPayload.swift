//
//  VoipSignal.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon + claude on 4/16/26.
//
//  Strong-contract types used to ferry WebRTC (Web Real Time
//  Communication) signalling messages between two Greet
//  participants.  A caller and callee exchange an Session
//  Description Protocol (SDP) "offer" and "answer", followed
//  by Interactive Connectivity Establishment (ICE) candidates.
//
//  The server acts as a pure relay: it receives one of these
//  payloads over a REST (`Request.relayVoipSignal`) or WebSocket
//  (`SocketPayload.voipSignal`) channel and forwards it to the
//  other participant in the Greet via the `WebSocketHub`.
//

import Foundation
/// Strong-contract payload for a single Web Real Time
/// Communication (WebRTC) signalling message.  The server
/// relays the entire payload unchanged to the other
/// participant in the Greet.
public struct VoipSignalPayload: Codable, Equatable, Hashable, Sendable {

    /// Identifies the Greet session this signalling message
    /// belongs to.  The server uses this to look up the
    /// participants and route the message to the non-sender.
    public let greetID: UUID

    /// The ``CallType`` the signalling message is associated
    /// with.  Included for completeness / client routing; the
    /// server does not branch on it.
    public let callType: CallType

    /// The actual signalling payload (Session Description
    /// Protocol offer/answer, or an Interactive Connectivity
    /// Establishment candidate).
    public let signal: VoipSignal

    /// Creates a new signalling payload.
    /// - Parameters:
    ///   - greetID: The Greet this signalling message belongs to.
    ///   - callType: The ``CallType`` that triggered the call.
    ///   - signal: The signalling message itself.
    public init(
        greetID: UUID,
        callType: CallType,
        signal: VoipSignal
    ) {
        self.greetID = greetID
        self.callType = callType
        self.signal = signal
    }
}
