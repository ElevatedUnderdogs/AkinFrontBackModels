//
//  NearbyAvailability.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 8/10/26.
//

import Foundation

/// The viewer's OWN status, returned alongside the nearby list.
///
/// The availability pause (the chip the user raises on themselves after a greet)
/// lives here rather than on a `NearbyUser`, because the viewer never appears in
/// their own nearby list. It has no cell to hang off.
public struct NearbySelfStatus: Codable, Hashable, Equatable, Sendable {

    /// When the viewer's self imposed pause lapses, or `nil` when they are open
    /// to meet ups.
    public var pausedUntil: Date?

    /// How long a freshly raised pause lasts, in seconds. The server owns the
    /// default so it can be retuned without an app release.
    public var pauseDefaultSeconds: Int

    /// Freezes the viewer has left today, and the daily ceiling.
    public var freezesRemainingToday: Int
    public var freezeAllowancePerDay: Int

    /// Reservations the viewer currently holds, and the ceiling on them.
    public var outstandingReservations: Int
    public var reservationAllowance: Int

    /// How many people are queued to meet the VIEWER.
    ///
    /// The count, never the identities. It is pacing information the member can
    /// act on (wrap up, or relax because nobody is waiting), while names or
    /// faces would turn the queue into a leaderboard, invite pre judging people
    /// before the app has introduced them, and expose reservers who have not
    /// chosen to be seen.
    ///
    /// It exists because the person raising a busy status had no surface
    /// anywhere telling them whether anyone was waiting on them. The greet
    /// screen carried the count, and the greet screen is precisely the screen
    /// they are not on between two coffees.
    public var peopleWaitingForYou: Int

    /// Whether the SERVER says this account may trigger a Demo Greet.
    ///
    /// GOAL_LOOP26 item 2R.20. The decision is the server's, from the signed in account's identity
    /// against the deployment's `DEMO_GREET_ACCOUNTS`, and it rides here because this is already
    /// the per caller bag that comes back with the nearby list. A client flag, a build
    /// configuration or a launch argument would all be flippable by anybody who inspects the
    /// binary, at which point the demo path is a shipped feature for every member, which is a worse
    /// problem than the one it was built to solve. The client renders what this says and nothing
    /// more; the endpoint refuses regardless of what the client believes.
    public var mayTriggerDemoGreet: Bool

    /// The other App Review account, when this one may trigger a Demo Greet, and `nil` otherwise.
    ///
    /// Item 2R.19 requires the counterpart to be the real second review account rather than a
    /// synthesized member, so the id comes from the server's own lookup of a configured review
    /// account. The client never picks it, and cannot: sending any other id is refused by
    /// `DemoGreetEligibility.requireDemoGreetAllowed`.
    public var demoGreetCounterpartId: UUID?

    public init(
        pausedUntil: Date? = nil,
        pauseDefaultSeconds: Int = 3600,
        freezesRemainingToday: Int = 0,
        freezeAllowancePerDay: Int = 0,
        outstandingReservations: Int = 0,
        reservationAllowance: Int = 0,
        peopleWaitingForYou: Int = 0,
        mayTriggerDemoGreet: Bool = false,
        demoGreetCounterpartId: UUID? = nil
    ) {
        self.pausedUntil = pausedUntil
        self.pauseDefaultSeconds = pauseDefaultSeconds
        self.freezesRemainingToday = freezesRemainingToday
        self.freezeAllowancePerDay = freezeAllowancePerDay
        self.outstandingReservations = outstandingReservations
        self.reservationAllowance = reservationAllowance
        self.peopleWaitingForYou = peopleWaitingForYou
        self.mayTriggerDemoGreet = mayTriggerDemoGreet
        self.demoGreetCounterpartId = demoGreetCounterpartId
    }

    /// Decodes a status from a server that predates `peopleWaitingForYou`
    /// without throwing, the same compatibility move every other later field in
    /// this package makes.
    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        pausedUntil = try container.decodeIfPresent(Date.self, forKey: .pausedUntil)
        pauseDefaultSeconds = try container.decodeIfPresent(Int.self, forKey: .pauseDefaultSeconds) ?? 3600
        freezesRemainingToday = try container.decodeIfPresent(Int.self, forKey: .freezesRemainingToday) ?? 0
        freezeAllowancePerDay = try container.decodeIfPresent(Int.self, forKey: .freezeAllowancePerDay) ?? 0
        outstandingReservations = try container.decodeIfPresent(Int.self, forKey: .outstandingReservations) ?? 0
        reservationAllowance = try container.decodeIfPresent(Int.self, forKey: .reservationAllowance) ?? 0
        peopleWaitingForYou = try container.decodeIfPresent(Int.self, forKey: .peopleWaitingForYou) ?? 0
        // Absent on every server that predates item 2R.18, and absent is the safe answer: no
        // control, no counterpart, nothing to render.
        mayTriggerDemoGreet = try container.decodeIfPresent(Bool.self, forKey: .mayTriggerDemoGreet) ?? false
        demoGreetCounterpartId = try container.decodeIfPresent(UUID.self, forKey: .demoGreetCounterpartId)
    }

    /// The sentence for the count, spelled rather than abbreviated, absent at
    /// zero. One place, so the busy row and the greet screen cannot disagree.
    public func waitingSentence() -> String? {
        switch peopleWaitingForYou {
        case ..<1: return nil
        case 1: return "1 person is waiting to meet you"
        default: return "\(peopleWaitingForYou) people are waiting to meet you"
        }
    }

    /// Whether the viewer's pause stands as of `now`.
    public func isPaused(asOf now: Date) -> Bool {
        guard let pausedUntil else { return false }
        return pausedUntil > now
    }

    /// Seconds left on the pause, floored at zero, or `nil` when none stands.
    public func pauseSecondsRemaining(asOf now: Date) -> Int? {
        guard let pausedUntil, pausedUntil > now else { return nil }
        return Int(pausedUntil.timeIntervalSince(now).rounded(.up))
    }
}
