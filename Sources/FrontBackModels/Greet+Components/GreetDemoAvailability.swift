//
//  GreetDemoAvailability.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP26. Which counterpart actions a Demo Greet can drive RIGHT NOW.
//
//  The first version of the demo cell offered all thirteen actions at all
//  times, which is wrong in a way that is worse than it looks. "They answer
//  your call" with nobody ringing, "They hang up" with no call, "They say you
//  met" before either of you has agreed to meet: each of those writes a row
//  into the ledger that describes a thing that cannot have happened, and the
//  screens downstream are then drawn from a history that is not a history.
//
//  So availability is DERIVED from the ledger rather than assumed, and it is
//  derived HERE, in the shared package, because both ends need the same answer
//  for different reasons. The client needs it to decide what is tappable and
//  what to say under a control that is not. The server needs it to refuse,
//  because a client's idea of what is possible is not a rule, it is a drawing.
//  One derivation, two callers, no drift.
//
//  Why a phase plus a call state rather than one flat enum of permutations.
//  The two are orthogonal: a call can be ringing while nobody has agreed to a
//  time, and two people can be on their way to a venue with no call at all. One
//  enum covering every combination would have had `bothAgreedAndRinging`,
//  `bothAgreedAndConnected`, `awaitingAgreementAndRinging` and so on, which is
//  a product of two independent facts written out by hand: every new case on
//  either axis multiplies, and the compiler cannot tell you which combination
//  you forgot. Two small types that each model one fact do not multiply.
//

import Foundation

/// Whether one counterpart action can be driven now, and if not, why not.
///
/// The reason is a member-facing sentence rather than a code, because it has
/// exactly two readers and both of them are people: a reviewer looking at a
/// control that is not tappable, and a reviewer reading the refusal when they
/// drive the endpoint directly. One sentence written once serves both.
public enum GreetDemoAvailability: Equatable, Sendable {

    case available

    /// Not now, with the sentence explaining what would have to be true first.
    case unavailable(reason: String)

    public var isAvailable: Bool {
        self == .available
    }

    public var reason: String? {
        if case .unavailable(let reason) = self { return reason }
        return nil
    }
}
