import Foundation
import StrongContractClient

// MARK: - Want to meet

/// The three single target meet mark calls share one payload and one response,
/// so they share one concrete type and differ only by name, which is also their
/// path. The payload is the target's id; the caller comes from the token.
public typealias MeetMarkRequest = Request<UUID, MeetMarkState>

extension MeetMarkRequest {

    /// Withdraw that mark. Inside the concealed window this cancels silently,
    /// with no signal in either direction.
    public static var unmarkWantToMeet: Self {
        .init(method: .post)
    }

    /// What the caller may see about one target. A pending match and no match
    /// are deliberately indistinguishable here, in the body AND in timing.
    public static var meetMarkState: Self {
        .init(method: .post)
    }
}
