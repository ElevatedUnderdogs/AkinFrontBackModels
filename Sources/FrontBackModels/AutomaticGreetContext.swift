import Foundation

// MARK: - The facts the policy needs

/// Everything the policy reads, gathered by the caller.
///
/// One struct rather than fifteen arguments, and every field is a fact rather than a verdict, so
/// the policy owns every decision and the caller owns every query. A caller that computed
/// "shouldSuppressForBusy" and passed a Bool would be making the ruling and the policy would be
/// rubber stamping it.
///
/// Members are named `scanner` and `candidate` rather than `user` and `otherUser`. The scan is
/// triggered by whichever member moved, so "the user" is an arbitrary one of the two, and
/// `S-C1-suppression-conditions.md` found EIGHT conditions that were checked for one side and not
/// the other precisely because the old code called one of them "the user".
public struct AutomaticGreetContext: Equatable, Sendable {

    public let scanner: Member
    public let candidate: Member

    /// Whether each member is inside an active greet with anybody.
    public let scannerIsInAGreet: Bool
    public let candidateIsInAGreet: Bool

    /// Whether either has blocked the other, in either direction.
    public let isBlockedEitherWay: Bool

    /// When this pair's last automatic greet was created, or nil if they have never had one.
    public let lastAutomaticGreetAt: Date?

    /// How that greet ended.
    public let lastAutomaticGreetOutcome: AutomaticGreetOutcome

    /// Whether this pair has an automatic greet that is still open and unanswered.
    public let hasPendingUnansweredGreet: Bool

    /// When the OLDEST automatic greet inside the cap's window was created for the scanner, or
    /// nil when there are none. The cap clears one window after that one, not one window from now.
    public let scannerOldestGreetInWindowAt: Date?

    /// The same for the CANDIDATE, so their cap clears one window after their own oldest greet
    /// rather than one window from now. Nil when they have none, or when a caller does not gather
    /// it, in which case the cap still fires and the date it reports is `now` plus a window.
    public let candidateOldestGreetInWindowAt: Date?

    /// When a freeze another member holds on the candidate lapses, or nil when there is none.
    public let candidateFrozenUntil: Date?

    /// Whether a venue exists between the two of them.
    public let hasVenueBetweenThem: Bool

    /// The moment being tested.
    public let now: Date

    /// The cap and its window, passed in rather than read from the policy's constants, so item
    /// S-C12's server tunable values reach the decision.
    public let cap: Int
    public let capWindow: TimeInterval

    /// The default pair cooldown, passed in for the same reason.
    public let defaultCooldown: TimeInterval

    public init(
        scanner: Member,
        candidate: Member,
        scannerIsInAGreet: Bool,
        candidateIsInAGreet: Bool,
        isBlockedEitherWay: Bool,
        lastAutomaticGreetAt: Date?,
        lastAutomaticGreetOutcome: AutomaticGreetOutcome,
        hasPendingUnansweredGreet: Bool,
        scannerOldestGreetInWindowAt: Date?,
        candidateOldestGreetInWindowAt: Date? = nil,
        candidateFrozenUntil: Date?,
        hasVenueBetweenThem: Bool,
        now: Date,
        cap: Int = AutomaticGreetCooldownPolicy.defaultMemberCap,
        capWindow: TimeInterval = AutomaticGreetCooldownPolicy.defaultMemberCapWindow,
        defaultCooldown: TimeInterval = AutomaticGreetCooldownPolicy.defaultPairCooldown
    ) {
        self.scanner = scanner
        self.candidate = candidate
        self.scannerIsInAGreet = scannerIsInAGreet
        self.candidateIsInAGreet = candidateIsInAGreet
        self.isBlockedEitherWay = isBlockedEitherWay
        self.lastAutomaticGreetAt = lastAutomaticGreetAt
        self.lastAutomaticGreetOutcome = lastAutomaticGreetOutcome
        self.hasPendingUnansweredGreet = hasPendingUnansweredGreet
        self.scannerOldestGreetInWindowAt = scannerOldestGreetInWindowAt
        self.candidateOldestGreetInWindowAt = candidateOldestGreetInWindowAt
        self.candidateFrozenUntil = candidateFrozenUntil
        self.hasVenueBetweenThem = hasVenueBetweenThem
        self.now = now
        self.cap = cap
        self.capWindow = capWindow
        self.defaultCooldown = defaultCooldown
    }
}
