import Foundation
import StrongContractClient

public typealias SetContextParticipationRequest =
    Request<ContextParticipationPayload, MemberContextEntry>

extension SetContextParticipationRequest {

    /// Switches a context on or off for the caller. Off is a WITHDRAWAL, not a view
    /// filter: they stop being discoverable and stop being matched in it.
    public static var setContextParticipation: Self {
        .init(method: .post)
    }
}
