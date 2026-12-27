import Foundation

/// Where the greet's NEGOTIATION stands, derived from the ledger.
///
/// This axis is only about agreeing on a time. Calls are the other axis, in
/// `GreetDemoCallState`, because the two move independently.
public enum GreetDemoPhase: String, Codable, Sendable, Hashable, CaseIterable {

    /// An ending action has been recorded, or the greeting carries an end date.
    /// Nothing is drivable: a greet that is over cannot acquire new history.
    case ended

    /// Nobody has agreed to a time yet. The opening state of every greet.
    case awaitingAgreement

    /// The VIEWER agreed to a time the counterpart has not matched. This is the
    /// state in which "they reject your time" means something.
    case viewerProposed

    /// The COUNTERPART agreed to a time the viewer has not matched.
    case counterpartProposed

    /// Both agreed to the same time. The greet is live: venue, route, travel
    /// progress, and the did-you-meet prompt all belong to this phase.
    case bothAgreed
}
