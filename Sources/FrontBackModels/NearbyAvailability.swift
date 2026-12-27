//
//  NearbyAvailability.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 8/10/26.
//

import Foundation

/// Whether a nearby member can be greeted right now, and if not, why not.
///
/// Before this existed the nearby list carried only a PRESENCE signal, computed
/// on the client from `NearbyUser.lastLocationUpdate`. Presence answers "have we
/// heard from them lately". It cannot answer "can I meet them", and the two came
/// apart the moment two viewers wanted the same person: the member stayed
/// present, was already mid greet with somebody else, and the list said nothing.
///
/// The four cases are ordered by how reachable the member is, most reachable
/// first, so `<` can be used directly as the refresh sort's primary key.
public enum NearbyAvailability: String, Codable, Hashable, CaseIterable, Comparable, Sendable {

    /// Greetable right now.
    case available

    /// Present and reachable by the app, but not open to a new meet up. Either
    /// they are inside a greet flow with somebody else, or they have raised
    /// their own availability pause. The viewer may join their reservation
    /// queue.
    case unavailable

    /// Their last known position is beyond the nearby radius. They are not a
    /// candidate until they come back.
    case outOfRange

    /// No live socket. They have left the app, so nothing can be delivered to
    /// them in the moment a greet needs.
    case offline

    /// Rank used both by `Comparable` and by the refresh sort. Lower sorts
    /// earlier, which is to say nearer the top of the list.
    public var reachabilityRank: Int {
        switch self {
        case .available: return 0
        case .unavailable: return 1
        case .offline: return 2
        case .outOfRange: return 3
        }
    }

    /// Whether tapping the member's cell can open a greet at all. `false` means
    /// the cell offers a reservation instead of a greet.
    public var acceptsGreetNow: Bool {
        self == .available
    }

    /// Whether a reservation queue makes sense for this member.
    ///
    /// Only `unavailable` qualifies, per the round 4 design specification:
    /// "a reservation is a queue to meet someone who is here; queuing for
    /// someone who left the area would manufacture a meeting neither party can
    /// complete." The same argument disposes of `offline`, where the app cannot
    /// even deliver the invitation when the queue moves. `available` is excluded
    /// for the opposite reason: there is nothing to wait for, so the answer is
    /// to tap, not to queue.
    public var acceptsReservation: Bool {
        self == .unavailable
    }

    public static func < (lhs: NearbyAvailability, rhs: NearbyAvailability) -> Bool {
        lhs.reachabilityRank < rhs.reachabilityRank
    }
}
