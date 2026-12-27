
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
        to: VenueAwarenessState
    ) -> Verdict {
        switch (from, to) {

        // From unaware.
        case (.unaware, .unaware):
            return .allowed
        case (.unaware, .pitched):
            return .allowed
        case (.unaware, .aware):
            return .allowed
        case (.unaware, .engaged):
            return .allowed
        case (.unaware, .declined):
            // Allowed on purpose, even though the ordinary path records the
            // introduction first and so arrives here from `pitched`. A refusal that
            // reaches the server without its matching shown-record is still a
            // refusal, and dropping it would put the venue back in the pool. Losing
            // a no is far more expensive than an out-of-order write.
            return .allowed

        // From pitched.
        case (.pitched, .unaware):
            return .rejected(
                Rejection(
                    from: from,
                    to: to,
                    reason: """
                    The introduction has already been shown to a customer standing in \
                    this venue. Whether or not anybody reported what happened, the \
                    venue may have been spoken to, so it is not unaware again.
                    """
                )
            )
        case (.pitched, .pitched):
            return .allowed
        case (.pitched, .aware):
            return .allowed
        case (.pitched, .engaged):
            return .allowed
        case (.pitched, .declined):
            return .allowed

        // From aware.
        case (.aware, .unaware):
            return .rejected(
                Rejection(
                    from: from,
                    to: to,
                    reason: """
                    The venue is on record as knowing what Map Mates is. Forgetting \
                    that would let the same venue be introduced from scratch on every \
                    shift.
                    """
                )
            )
        case (.aware, .pitched):
            return .allowed
        case (.aware, .aware):
            return .allowed
        case (.aware, .engaged):
            return .allowed
        case (.aware, .declined):
            return .allowed

        // From engaged.
        case (.engaged, .unaware):
            return .rejected(
                Rejection(
                    from: from,
                    to: to,
                    reason: """
                    Somebody at this venue has generated a referral code. That record \
                    exists, so the venue cannot be treated as never having heard of \
                    the app.
                    """
                )
            )
        case (.engaged, .pitched):
            return .rejected(
                Rejection(
                    from: from,
                    to: to,
                    reason: """
                    A participating venue does not need introducing. Showing the card \
                    for it would pitch a venue that is already running the thing being \
                    pitched.
                    """
                )
            )
        case (.engaged, .aware):
            return .rejected(
                Rejection(
                    from: from,
                    to: to,
                    reason: """
                    Participation is stronger than awareness. Dropping back to aware \
                    would lose the fact that a code exists, which is the fact the \
                    venue's own report is built on.
                    """
                )
            )
        case (.engaged, .engaged):
            return .allowed
        case (.engaged, .declined):
            return .allowed

        // From declined.
        case (.declined, .unaware):
            return .rejected(
                Rejection(
                    from: from,
                    to: to,
                    reason: """
                    The venue said no. Forgetting that is exactly how a venue gets \
                    asked again next week by somebody who does not know.
                    """
                )
            )
        case (.declined, .pitched):
            return .allowed
        case (.declined, .aware):
            // A venue only gets a second introduction once the ninety day freeze has
            // elapsed, so reaching this pair means somebody there has now said they
            // know it and are interested. That is a real change of position and the
            // state should follow it. What stops the venue being asked repeatedly
            // afterwards is the cooldown policy, not this table.
            return .allowed
        case (.declined, .engaged):
            return .allowed
        case (.declined, .declined):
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
        }
    }
}
