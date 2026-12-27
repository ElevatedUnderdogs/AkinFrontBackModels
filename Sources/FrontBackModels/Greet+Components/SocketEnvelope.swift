//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 9/19/25.
//

import Foundation

public enum SocketPayload: Codable {

    case greetUpdate(Greet.Notification)
    case greetEvent(GreetEvent)
    case nearbyUserUpdate
    case pong

    /// A Web Real Time Communication (WebRTC) signalling
    /// message being relayed from one Greet participant to
    /// the other.  Carries the Session Description Protocol
    /// offer/answer or Interactive Connectivity
    /// Establishment candidate for the active VoIP call.
    case voipSignal(VoipSignalPayload)

    /// One nearby member's availability, freeze, or queue state
    /// changed while the recipient was looking at them.
    ///
    /// This is what `nearbyUserUpdate` above could not be. That
    /// case carries no payload, so the only thing a client can do
    /// with it is refetch the whole list, which is precisely the
    /// wholesale reshuffle the freeze feature exists to prevent.
    /// This one names the single member who changed and what they
    /// changed to, so the client can redraw one cell in place.
    case nearbyStateUpdate(NearbyStateUpdate)

    /// A reservation the recipient placed has come due: the member
    /// they were queued for is greetable, and the recipient is at
    /// the front of the queue.
    case reservationMatured(ReservationMatured)
}
