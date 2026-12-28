import Foundation

// MARK: - Outcome

/// What the customer reports happened when they introduced Map Mates to the venue.
///
/// `skipped` is a first class outcome rather than an absence, because a customer
/// choosing not to introduce it is information about the moment, and because the
/// card was still shown, which still spends the venue's pitch budget.
public enum VenueAskOutcome: String, Codable, Sendable, Hashable, CaseIterable {

    /// The staff had not heard of it, and did not refuse.
    ///
    /// The case name says receptive and the label a person taps says "they had not
    /// heard of it", which are two different sentences about one answer. The freeze
    /// is timed on the second: a venue that is new to this and did not say no is a
    /// venue where the next conversation is the one that lands, so seven days.
    ///
    /// It is deliberately not "they were enthusiastic". Nobody taps that honestly.
    case receptive

    /// The staff already knew about Map Mates.
    case alreadyKnew

    /// The staff heard it and did not want it.
    case notReceptive

    /// The staff were rude, or made the customer feel unwelcome.
    ///
    /// Separate from ``notReceptive`` on purpose. "Not interested" is a decision
    /// about Map Mates and buys the ordinary refusal freeze. This one is about how
    /// the staff treated somebody we sent, so it escalates: see
    /// ``VenueCooldownPolicy/hostileReportWait(currentWait:)``.
    case staffRude

    /// There was no opening: a queue, a rush, nobody free to talk to.
    case noChance

    /// The customer dismissed the card without introducing anything.
    case skipped

    /// None of the fixed answers fit, so the customer described what the staff
    /// said in their own words, carried in ``VenueOutcomeReport/note``.
    ///
    /// On its own this says nothing certain about the venue, so the awareness
    /// state and the cooldown treat it like ``noChance`` until the server has
    /// read the note. The server reads the words (a free sentiment pass first, a
    /// cheap model only when that pass is unsure) and may then time the next
    /// introduction as if the answer had been ``receptive`` or ``notReceptive``.
    case other
}
