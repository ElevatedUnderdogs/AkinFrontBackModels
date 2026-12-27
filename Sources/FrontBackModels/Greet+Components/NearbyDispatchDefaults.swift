//
//  NearbyFeatureFlag.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 8/10/26.
//

import Foundation

/// Server owned limits and durations for the dispatch features.
///
/// These are values the product will want to retune (thirty seconds, three
/// freezes, one hour) and every one of them is quoted in user facing copy, so
/// they are named once here and read from the server's `NearbySelfStatus` at
/// runtime. The constants below are only the fallback for a client that has not
/// heard from the server yet.
public enum NearbyDispatchDefaults {

    /// Default freeze hold, in seconds. The product brief says "let's say
    /// thirty seconds as the default".
    public static let freezeSeconds: Int = 30

    /// The hold while VoiceOver is running. See
    /// ``NearbyFeatureFlag/extendsFreezeForVoiceOver``.
    public static let freezeSecondsWithVoiceOver: Int = 60

    /// Ceiling on a single freeze request, so a client cannot ask for an hour.
    public static let freezeMaximumSeconds: Int = 120

    /// Freezes one member may place per calendar day.
    public static let freezeAllowancePerDay: Int = 3

    /// Default availability pause, in seconds. The brief says "maybe an hour or
    /// something".
    public static let pauseSeconds: Int = 3600

    /// Ceiling on a single pause request.
    public static let pauseMaximumSeconds: Int = 60 * 60 * 8

    /// Reservations one member may hold at once. The brief says "maybe they can
    /// only have, like, two or three".
    public static let reservationAllowance: Int = 3

    /// How long a reservation survives without maturing before it is dropped.
    /// Without this, a queue accumulates people who left hours ago and the
    /// person at the front is a ghost.
    public static let reservationTimeToLiveSeconds: Int = 60 * 60 * 2

    /// Beyond this many metres a member is reported as out of range.
    public static let outOfRangeMeters: Double = 1_000
}
