import Foundation

// MARK: - Transitions

/// Whether one awareness state may follow another, and why not when it may not.
///
/// Every ordered pair of states is decided here explicitly. The switch has no
/// `default:` arm, so adding a state to ``VenueAwarenessState`` is a compile error
/// in this file rather than a silent fall-through to some catch-all behaviour.
public enum VenueAwarenessTransition {

    /// Decides one ordered pair. Total over all twenty five pairs.
    ///
    /// The regressions are all rejected on the same principle: awareness is
    /// knowledge the venue now has, and knowledge does not un-happen. A venue that
    /// has seen the introduction cannot become `unaware` again just because the
    /// person who showed it left the job.
    public static func verdict(
        from: VenueAwarenessState,
        to: VenueAwarenessState  // swiftlint:disable:this identifier_name
    ) -> Verdict {
        switch from {
        case .unaware: return verdictFromUnaware(from: from, destination: to)
        case .pitched: return verdictFromPitched(from: from, destination: to)
        case .aware: return verdictFromAware(from: from, destination: to)
        case .engaged: return verdictFromEngaged(from: from, destination: to)
        case .declined: return verdictFromDeclined(from: from, destination: to)
        }
    }

    private static func verdictFromUnaware(from: VenueAwarenessState, destination: VenueAwarenessState) -> Verdict {
        switch destination {
        case .unaware:
            return .allowed
        case .pitched:
            return .allowed
        case .aware:
            return .allowed
        case .engaged:
            return .allowed
        case .declined:
            // Allowed on purpose, even though the ordinary path records the
            // introduction first and so arrives here from `pitched`. A refusal that
            // reaches the server without its matching shown-record is still a
            // refusal, and dropping it would put the venue back in the pool. Losing
            // a no is far more expensive than an out-of-order write.
            return .allowed
        }
    }

    private static func verdictFromPitched(from: VenueAwarenessState, destination: VenueAwarenessState) -> Verdict {
        switch destination {
        case .unaware:
            return .rejected(
                Rejection(
                    from: from,
                    to: destination,
                    reason: """
                    The introduction has already been shown to a customer standing in \
                    this venue. Whether or not anybody reported what happened, the \
                    venue may have been spoken to, so it is not unaware again.
                    """
                )
            )
        case .pitched:
            return .allowed
        case .aware:
            return .allowed
        case .engaged:
            return .allowed
        case .declined:
            return .allowed
        }
    }

    private static func verdictFromAware(from: VenueAwarenessState, destination: VenueAwarenessState) -> Verdict {
        switch destination {
        case .unaware:
            return .rejected(
                Rejection(
                    from: from,
                    to: destination,
                    reason: """
                    The venue is on record as knowing what Map Mates is. Forgetting \
                    that would let the same venue be introduced from scratch on every \
                    shift.
                    """
                )
            )
        case .pitched:
            return .allowed
        case .aware:
            return .allowed
        case .engaged:
            return .allowed
        case .declined:
            return .allowed
        }
    }

    private static func verdictFromEngaged(from: VenueAwarenessState, destination: VenueAwarenessState) -> Verdict {
        switch destination {
        case .unaware:
            return .rejected(
                Rejection(
                    from: from,
                    to: destination,
                    reason: """
                    Somebody at this venue has generated a referral code. That record \
                    exists, so the venue cannot be treated as never having heard of \
                    the app.
                    """
                )
            )
        case .pitched:
            return .rejected(
                Rejection(
                    from: from,
                    to: destination,
                    reason: """
                    A participating venue does not need introducing. Showing the card \
                    for it would pitch a venue that is already running the thing being \
                    pitched.
                    """
                )
            )
        case .aware:
            return .rejected(
                Rejection(
                    from: from,
                    to: destination,
                    reason: """
                    Participation is stronger than awareness. Dropping back to aware \
                    would lose the fact that a code exists, which is the fact the \
                    venue's own report is built on.
                    """
                )
            )
        case .engaged:
            return .allowed
        case .declined:
            return .allowed
        }
    }

    private static func verdictFromDeclined(from: VenueAwarenessState, destination: VenueAwarenessState) -> Verdict {
        switch destination {
        case .unaware:
            return .rejected(
                Rejection(
                    from: from,
                    to: destination,
                    reason: """
                    The venue said no. Forgetting that is exactly how a venue gets \
                    asked again next week by somebody who does not know.
                    """
                )
            )
        case .pitched:
            return .allowed
        case .aware:
            // A venue only gets a second introduction once the ninety day freeze has
            // elapsed, so reaching this pair means somebody there has now said they
            // know it and are interested. That is a real change of position and the
            // state should follow it. What stops the venue being asked repeatedly
            // afterwards is the cooldown policy, not this table.
            return .allowed
        case .engaged:
            return .allowed
        case .declined:
            return .allowed
        }
    }

    /// The state a reported outcome produces, given where the venue is now.
    ///
    /// The result is always a state the transition table allows from `current`, so
    /// this function and ``verdict(from:to:)`` cannot disagree.
    public static func state(
        after outcome: VenueAskOutcome,
        from current: VenueAwarenessState
    ) -> VenueAwarenessState {
        switch outcome {
        case .receptive:
            // Interested but not signed up. Aware, and on the short freeze.
            return current == .engaged ? .engaged : .aware

        case .alreadyKnew:
            return current == .engaged ? .engaged : .aware

        case .notReceptive:
            return .declined

        case .staffRude:
            // Hostile is a refusal and then some. The state is the same; the wait
            // the refusal buys is what differs.
            return .declined

        case .noChance:
            // The customer never got to say anything, so the venue learned nothing.
            // The pitch is still spent, which is why the state stays at pitched
            // rather than reverting.
            return current == .unaware ? .pitched : current

        case .skipped:
            // The customer chose not to introduce it. Same reasoning as noChance:
            // the card was shown, so the budget is spent, but the venue is no wiser.
            return current == .unaware ? .pitched : current

        case .other:
            // Free text the server has not read yet says nothing certain about what
            // the venue knows, so this moves exactly as far as noChance does.
            return current == .unaware ? .pitched : current
        }
    }
}
