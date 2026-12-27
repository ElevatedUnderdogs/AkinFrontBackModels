//
//  NearbyAvailability.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 8/10/26.
//

import Foundation

/// The live, viewer-relative state of one nearby member.
///
/// Viewer-relative is the important half. Two viewers looking at the same member
/// at the same instant legitimately see different things: the one who placed a
/// freeze may still greet, everybody else may not. Rather than ship one global
/// blob and make each client work out which parts apply to it, the server
/// resolves the viewer's perspective and sends the answer.
public struct NearbyInteractionState: Codable, Hashable, Equatable, Sendable {

    /// Whether this member accepts a greet right now, from the viewer's side.
    public var availability: NearbyAvailability

    /// When the current freeze lapses, or `nil` when nobody holds one.
    ///
    /// A freeze is a short exclusive hold. While it stands, this member keeps a
    /// fixed position in the holder's list and refuses greets from everybody
    /// except the holder.
    public var frozenUntil: Date?

    /// `true` when the freeze in `frozenUntil` belongs to the viewer.
    ///
    /// This is the whole point of the freeze: the holder still gets to tap, and
    /// everybody else is held off. A client must never infer this from
    /// `frozenUntil` alone, because that field is non nil for both parties.
    public var frozenByViewer: Bool

    /// How many people are queued to meet this member.
    public var reservationQueueLength: Int

    /// The viewer's own one based place in that queue, or `nil` when the viewer
    /// has not reserved. `1` means next.
    public var viewerReservationPosition: Int?

    /// Straight line distance from the viewer, in metres, when the server could
    /// compute it. Drives the refresh sort's secondary key and the out of range
    /// determination.
    public var distanceMeters: Double?

    public init(
        availability: NearbyAvailability = .available,
        frozenUntil: Date? = nil,
        frozenByViewer: Bool = false,
        reservationQueueLength: Int = 0,
        viewerReservationPosition: Int? = nil,
        distanceMeters: Double? = nil
    ) {
        self.availability = availability
        self.frozenUntil = frozenUntil
        self.frozenByViewer = frozenByViewer
        self.reservationQueueLength = reservationQueueLength
        self.viewerReservationPosition = viewerReservationPosition
        self.distanceMeters = distanceMeters
    }

    /// The state a member is assumed to be in when the server predates this type
    /// entirely. Everybody is greetable, nobody is frozen, no queues exist, which
    /// is exactly how the app behaved before this feature.
    public static var legacyDefault: NearbyInteractionState {
        NearbyInteractionState()
    }

    /// Whether a freeze is standing AS OF a given instant.
    ///
    /// Takes `now` rather than reading the clock so the caller can be tested and
    /// so a countdown and a gate can be evaluated against the same instant.
    /// `frozenUntil` in the past is treated as no freeze at all, which lets a
    /// client keep rendering correctly through the gap between expiry and the
    /// socket message that announces it.
    public func isFrozen(asOf now: Date) -> Bool {
        guard let frozenUntil else { return false }
        return frozenUntil > now
    }

    /// Whether the VIEWER may open a greet with this member as of `now`.
    ///
    /// One place decides this, deliberately. The rule reads simply, and it has
    /// three separate ways to say no, so spreading it across call sites is how
    /// two of them end up disagreeing.
    public func viewerMayGreet(asOf now: Date) -> Bool {
        guard availability.acceptsGreetNow else { return false }
        guard isFrozen(asOf: now) else { return true }
        return frozenByViewer
    }

    /// Seconds left on the standing freeze, floored at zero, or `nil` when no
    /// freeze stands. Countdown copy reads from here so it can never show a
    /// negative interval.
    public func freezeSecondsRemaining(asOf now: Date) -> Int? {
        guard let frozenUntil, frozenUntil > now else { return nil }
        return Int(frozenUntil.timeIntervalSince(now).rounded(.up))
    }
}
