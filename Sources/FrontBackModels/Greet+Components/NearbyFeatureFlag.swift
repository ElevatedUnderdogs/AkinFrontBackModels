//
//  NearbyFeatureFlag.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 8/10/26.
//

import Foundation

/// Client-controlled feature flags for the nearby list's meet up dispatch
/// features: freeze, availability pause, reservations, choose for me, and the
/// multi column layout.
///
/// Shaped after ``CallKitFeatureFlag`` on purpose. Same idea, same ergonomics:
/// a master switch, one boolean per feature, and an `isEnabled(for:)` that
/// refuses everything while the master switch is down. Every code path that
/// renders or acts on one of these features checks its flag first, so any one of
/// them can be taken back out without a server round trip and without unpicking
/// the code that surrounds it.
///
/// The defaults below are the SHIPPING defaults. A feature that is not yet
/// proven in the field starts `false` and is switched on from the app delegate.
public enum NearbyFeatureFlag {

    // MARK: - Individual flags

    /// Master switch. While `false`, none of the features below render and none
    /// of their requests are sent, so the nearby list behaves exactly as it did
    /// before this work landed.
    public static var isNearbyDispatchEnabled: Bool = false

    /// The freeze control: a short exclusive hold that pins a member's place in
    /// the list and keeps other viewers from greeting them.
    public static var isFreezeEnabled: Bool = true

    /// The self applied availability pause, raised after a greet so new meet ups
    /// do not interrupt one already under way.
    public static var isAvailabilityPauseEnabled: Bool = true

    /// The reservation queue offered on a member who is not greetable now.
    public static var isReserveEnabled: Bool = true

    /// The button that picks a candidate on the user's behalf.
    public static var isChooseForMeEnabled: Bool = true

    /// The one, two, or three column layout choice for the nearby list.
    public static var isColumnLayoutEnabled: Bool = true

    /// Live availability updates arriving over the WebSocket. With this off the
    /// list still shows availability, it just will not change until the next
    /// fetch or refresh.
    public static var isLiveAvailabilityEnabled: Bool = true

    /// Whether placing a freeze PROMOTES that member to the top of the list.
    ///
    /// The one genuine disagreement between the product owner and the round 4
    /// design, so it is a switch rather than somebody's silent choice.
    ///
    /// `true` (the default) is the owner's own worked example: "perhaps, he
    /// could jump to the top of the array, and it would scroll to the top. Um,
    /// that way, everything else could be after Jerry."
    ///
    /// `false` is the design's revision, which argues that the one control whose
    /// purpose is to STOP the list moving must not itself be the biggest source
    /// of motion, and that promoting reshuffles exactly the people the freezer
    /// was comparing.
    ///
    /// Both behaviours are built and both are correct implementations of the
    /// pin. Flipping this changes nothing else: the member is held in place
    /// either way, only their index differs.
    public static var promotesFrozenMemberToTop: Bool = true

    /// Whether a freeze runs longer while VoiceOver is on.
    ///
    /// The round 4 design asks for 60 seconds instead of 30, on the grounds that
    /// hearing one cell read out and then swiping to its controls as separate
    /// elements consumes most of a 30 second budget, so the feature is timed for
    /// a sighted glance rather than for a screen reader user.
    ///
    /// A flag rather than a silent choice, because giving one group of users a
    /// different amount of a rationed resource is a product decision, not an
    /// implementation detail. Defaults to ON: the argument for it is strong and
    /// the cost of being wrong is that somebody gets slightly longer to decide.
    public static var extendsFreezeForVoiceOver: Bool = true

    /// The hold a freeze should run for, given the current settings.
    ///
    /// One place decides it, so the countdown, the server request, and the
    /// depleting ring cannot disagree about how long the freeze is.
    public static func freezeSeconds(isVoiceOverRunning: Bool) -> Int {
        guard extendsFreezeForVoiceOver, isVoiceOverRunning else {
            return NearbyDispatchDefaults.freezeSeconds
        }
        return NearbyDispatchDefaults.freezeSecondsWithVoiceOver
    }


    // MARK: - Convenience

    /// Whether a specific feature is live under the current configuration.
    /// - Parameter feature: The feature to evaluate.
    /// - Returns: `true` when the feature's own flag is on AND the master
    ///   switch is on.
    public static func isEnabled(for feature: Feature) -> Bool {
        guard isNearbyDispatchEnabled else { return false }
        switch feature {
        case .freeze: return isFreezeEnabled
        case .availabilityPause: return isAvailabilityPauseEnabled
        case .reserve: return isReserveEnabled
        case .chooseForMe: return isChooseForMeEnabled
        case .columnLayout: return isColumnLayoutEnabled
        case .liveAvailability: return isLiveAvailabilityEnabled
        }
    }

    /// Whether anything in this family is live. Used to decide whether the
    /// nearby list needs its live state plumbing at all.
    public static var isAnyNearbyDispatchFeatureEnabled: Bool {
        Feature.allCases.contains { isEnabled(for: $0) }
    }

    /// Restores every flag to its shipping default. Exists so a test can undo
    /// whatever it toggled without each test knowing the whole set.
    public static func resetToDefaults() {
        isNearbyDispatchEnabled = false
        isFreezeEnabled = true
        isAvailabilityPauseEnabled = true
        isReserveEnabled = true
        isChooseForMeEnabled = true
        isColumnLayoutEnabled = true
        isLiveAvailabilityEnabled = true
        promotesFrozenMemberToTop = true
        extendsFreezeForVoiceOver = true
    }
}
