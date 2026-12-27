import Foundation
import StrongContractClient

/// The mark itself carries what the caller was reading, so the three calls no longer share one
/// payload: GOAL_LOOP34 D1.M1. The body still decodes a bare id, which is what older clients send.
public typealias MarkWantToMeetRequest = Request<MarkWantToMeetPayload, MeetMarkState>

extension MarkWantToMeetRequest {

    /// Mark privately that the caller wants to meet the target, and store the question or answer
    /// they were reading when they did.
    public static var markWantToMeet: Self {
        .init(method: .post)
    }
}
