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

extension VoipSignal {
    enum CodingKeys: String, CodingKey {
        case caseType
        case sdp
        case sdpMLineIndex
        case sdpMid
    }
}
