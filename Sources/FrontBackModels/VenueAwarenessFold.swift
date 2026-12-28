import Foundation

/// Where a venue stands, computed from its introductions as they stand now.
///
/// This replaces a snapshot. Each row used to record the state it displaced when
/// its answer moved the venue, and a withdrawal put that snapshot back. The
/// snapshot is taken at write time and the correct answer depends on what every
/// row carries NOW, so every attempt to make it behave was another guard on top of
/// a value that was already stale. Four consecutive adversarial passes found a
/// defect in it and three of those defects were introduced by the previous pass's
/// fix, which is a stronger argument about the design than any one of the defects.
///
/// Two sequences it could not get right, both of which this fold answers the same
/// way whichever order the taps arrive in:
///
/// - Three taps. A refuses, B says it went well, A takes the refusal back. The old
///   object left the venue frozen for ninety days with nobody on record as having
///   refused it, and the same three answers in the other order gave seven.
/// - Four taps. Both people refuse, both retract, and the venue was frozen with
///   both rows reading `skipped`.
///
/// The order of the terms is the whole of the policy:
///
/// 1. The venue's own standing refusal. Its word outranks a code it made earlier,
///    because asking to be left alone is a later and more specific instruction than
///    having once joined.
/// 2. A code exists. Engagement is monotone against customers: a code cannot be
///    revoked from a customer's report, which is what makes the three transitions
///    out of `engaged` that the table rejects unreachable.
/// 3. Any standing refusal, which by here is a customer's.
/// 4. The most recent word that implies a state, the venue's own ranked above a
///    customer's.
/// 5. Shown, and nothing said since.
public enum VenueAwarenessFold {

    /// What one row implies about the venue, if anything.
    ///
    /// `notReceptive` implies nothing HERE, deliberately. Terms one and three own
    /// refusals, and both bound them by the freeze the refusal bought. If this term
    /// also mapped `notReceptive` to `declined`, a refusal that had aged out would
    /// be excluded by the earlier term and readmitted by this one, and the ninety
    /// days would never end.
    ///
    /// `noChance` implies nothing by design: the customer never got to say
    /// anything, so the venue learned nothing. `skipped` is the same. Both still
    /// spend the venue's pitch budget, which is a fact about the row rather than
    /// about the venue's state, and term five is what carries it.
    static func implication(of row: VenuePitchStanding) -> VenueStateImplication? {
        // A scan is the venue's own action rather than a customer's report of it,
        // so it needs no outcome to count and no new column to record it.
        if let scannedAt = row.venueScannedAt {
            return VenueStateImplication(state: .aware, instant: scannedAt, isVenuesOwnWord: true)
        }
        switch row.outcome {
        case .receptive, .alreadyKnew:
            return VenueStateImplication(
                state: .aware,
                instant: row.spokeAt,
                isVenuesOwnWord: row.source == .venueBranch
            )
        case .notReceptive, .staffRude, .noChance, .skipped, .other, .none:
            return nil
        }
    }

    /// Whether this row carries a refusal that nobody took back and that is still
    /// inside the freeze it bought.
    ///
    /// Timed from `shownAt` rather than from when the answer was reported, because
    /// that is the clock ``VenueCooldownPolicy`` times the same ninety days on. Two
    /// clocks for one freeze is a venue that the cooldown will offer again while
    /// this still reads it as declined, or the other way round, and which of the two
    /// a reader gets would depend on how long the customer took to answer.
    ///
    /// Ordering, in term four, uses the reporting instant instead. That is a
    /// different question: which of two answers is the venue's latest word, rather
    /// than how long ago the introduction it belongs to happened.
    static func holdsAStandingRefusal(
        _ row: VenuePitchStanding,
        now: Date,
        freeze: TimeInterval
    ) -> Bool {
        guard row.outcome == .notReceptive || row.outcome == .staffRude else { return false }
        // The venue's own no is aged from when the venue said it.
        //
        // A customer's report is aged from `shownAt`, which is when the exchange
        // at the counter happened and the clock the cooldown times the same ninety
        // days on. The venue's own refusal comes from the App Clip, which is
        // reached by scanning a code that has no age bound at all, so a venue
        // tapping "we are not interested" on a code printed three months ago was
        // told "nobody will be shown this for your venue again for ninety days"
        // and the refusal was dropped on the spot for being older than the card it
        // arrived on. An adversarial pass constructed it. The venue's word is the
        // one thing in this system that should never be discarded for arriving
        // late.
        let spokeAt = row.source == .venueBranch ? row.spokeAt : row.shownAt
        return spokeAt >= now.addingTimeInterval(-freeze)
    }

    /// Where the venue stands, given every introduction it has had.
    public static func state(
        of rows: [VenuePitchStanding],
        now: Date,
        declinedFreeze: TimeInterval = VenueCooldownPolicy.declinedFreeze
    ) -> VenueAwarenessState {
        guard rows.isEmpty == false else { return .unaware }

        let standingRefusals = rows.filter {
            holdsAStandingRefusal($0, now: now, freeze: declinedFreeze)
        }

        // 1 and 2. The venue's own two acts, in the order it made them.
        //
        // A venue that asked to be left alone after making a code is declined: the
        // later instruction is the one it gave. A venue that made a code after
        // refusing has changed its mind in the other direction, and dragging it back
        // to declined would freeze somebody who is now running the thing.
        //
        // Ordering rather than ranking, because the same two facts in the two orders
        // are two different stories, and a rank can only tell one of them.
        let venuesOwnRefusal = standingRefusals
            .filter { $0.source == .venueBranch }
            .map(\.spokeAt)
            .max()
        let joinedAt = rows.compactMap(\.venueJoinedAt).max()

        switch (venuesOwnRefusal, joinedAt) {
        case (.some(let refused), .some(let joined)):
            return refused >= joined ? .declined : .engaged
        case (.some, .none):
            return .declined
        case (.none, .some):
            return .engaged
        case (.none, .none):
            break
        }

        // 3. Somebody there was told no, and said so through a customer.
        if standingRefusals.isEmpty == false {
            return .declined
        }

        // 4. The most recent word that implies anything, the venue's own first.
        let implications = rows.compactMap(implication(of:))
        let latestImplication = implications.max { left, right in
            if left.isVenuesOwnWord != right.isVenuesOwnWord {
                return right.isVenuesOwnWord
            }
            return left.instant < right.instant
        }
        if let latest = latestImplication {
            return latest.state
        }

        // 5. Shown, and nothing said.
        return .pitched
    }
}
