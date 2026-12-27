import Foundation

/// Where the greet's CALL stands, derived from the ledger.
///
/// A call is a sequence, `callInitiated` then one of `callAnswered`,
/// `callDeclined` or `callEnded`, so the live state is decided by the LAST
/// CallKit action rather than by counting them. Reading the last one is also
/// what makes a second call later in the same greet work correctly.
public enum GreetDemoCallState: String, Codable, CaseIterable, Sendable, Hashable {

    /// No call has been started, or the last one is over.
    case none

    /// The VIEWER started a call that nobody has answered or declined yet.
    /// This is the only state in which the counterpart answering or declining
    /// is a thing that could happen.
    case ringingFromViewer

    /// The COUNTERPART started a call the viewer has not answered.
    case ringingFromCounterpart

    /// A call is connected. The only state in which hanging up means anything.
    case connected
}
