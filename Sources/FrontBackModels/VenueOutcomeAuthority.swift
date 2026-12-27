import Foundation

/// Decides which of two outcome reports about one introduction wins.
public enum VenueOutcomeAuthority {

    /// Decides one report, from stated facts, with no database and no side effects.
    ///
    /// Three rules, in this order:
    ///
    /// 1. The venue's own word is not overwritten by a customer's guess about it.
    /// 2. A surface may correct itself.
    /// 3. A card outranks a rating screen, because the card is answered at the
    ///    counter and the rating screen is answered from memory hours later.
    public static func decide(_ context: VenueOutcomeContext) -> VenueOutcomeDecision {
        guard let existing = context.existing else {
            return VenueOutcomeDecision(
                writesTheAnswer: true,
                reason: "Nothing was reported for this introduction before, so this is what it says."
            )
        }
        _ = existing

        // 1. The venue answered for itself.
        if context.existingSource == .venueBranch, context.source != .venueBranch {
            return VenueOutcomeDecision(
                writesTheAnswer: false,
                reason: """
                The venue answered for itself on this introduction, and a customer \
                reporting how the counter reacted is a guess about somebody else.
                """
            )
        }

        // 2 and 3. A surface corrects itself, and a card outranks a rating screen.
        //
        // The self-correction clause is what makes a withdrawal work from the
        // rating screen. The chip there is only ever offered when the card went
        // unanswered, so the first tap writes with `ratingScreen` and taking it
        // back is necessarily the second report from that same surface. Without
        // this the withdrawal was a no-op that answered 200, and the customer
        // watched an answer they had retracted go on buying the venue a freeze.
        let sameSurface = context.existingSource == context.source
        guard context.source == .card || sameSurface else {
            return VenueOutcomeDecision(
                writesTheAnswer: false,
                reason: """
                This introduction already carries an answer from a surface this one \
                does not outrank, so it is left as it is.
                """
            )
        }

        return VenueOutcomeDecision(
            writesTheAnswer: true,
            reason: "Recorded, and where the venue stands is read back from every introduction it has had."
        )
    }
}
