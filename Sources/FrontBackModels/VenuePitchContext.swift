import Foundation

// MARK: - Cooldown policy

/// Everything the cooldown policy is allowed to look at.
///
/// A struct rather than five arguments so that adding an input is a visible change
/// at every call site, and so the table driven test can name its cases.
public struct VenuePitchContext: Equatable, Sendable {

    /// What the venue's awareness was when this pitch was considered.
    public let state: VenueAwarenessState

    /// The most recently reported outcome for this venue, or nil when the card has
    /// been shown and nobody has reported anything.
    public let lastOutcome: VenueAskOutcome?

    /// How many times the card has been shown for this venue inside the counting
    /// window, which the caller defines. The server uses thirty days.
    public let pitchCountInWindow: Int

    /// The bucket the moment being tested falls in.
    /// Which part of the venue's day this falls in, in the venue's own timezone.
    public let shiftBucket: VenueShiftBucket

    /// The bucket the most recent pitch fell in, or nil when there has been none.
    public let lastPitchShiftBucket: VenueShiftBucket?

    /// When the most recent pitch happened, or nil when there has been none.
    public let lastPitchAt: Date?

    /// When this venue was most recently told no, over every introduction it has
    /// had, or nil when nobody has refused it.
    ///
    /// Separate from `lastPitchAt`, and the separation is the point. The declined
    /// branch used to time the ninety days from the last pitch, and every lookup
    /// feeding that value excludes the greet being asked about, because a greet's
    /// own two rows must not suppress each other. So the second person in the same
    /// meet was handed an eligible verdict minutes after the first was told no,
    /// and a venue whose last OTHER introduction was three months ago was eligible
    /// on the day it refused. An adversarial pass walked both sequences.
    public let lastRefusalAt: Date?

    /// What this venue was already waiting, before the outcome being evaluated.
    ///
    /// Only the hostile report branch reads it, because that is the one rule whose
    /// answer depends on the wait already in force rather than on the outcome alone.
    /// Nil, and the floor applies, when the venue has never been frozen.
    public let currentWait: TimeInterval?

    /// The moment being tested.
    public let now: Date

    public init(
        state: VenueAwarenessState,
        lastOutcome: VenueAskOutcome?,
        pitchCountInWindow: Int,
        shiftBucket: VenueShiftBucket,
        lastPitchShiftBucket: VenueShiftBucket?,
        lastPitchAt: Date?,
        lastRefusalAt: Date? = nil,
        currentWait: TimeInterval? = nil,
        now: Date
    ) {
        self.state = state
        self.lastOutcome = lastOutcome
        self.pitchCountInWindow = pitchCountInWindow
        self.shiftBucket = shiftBucket
        self.lastPitchShiftBucket = lastPitchShiftBucket
        self.lastPitchAt = lastPitchAt
        self.lastRefusalAt = lastRefusalAt
        self.currentWait = currentWait
        self.now = now
    }
}
