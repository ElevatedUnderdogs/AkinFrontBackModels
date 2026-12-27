import Foundation
import StrongContractClient

/// Everyone the caller has marked. Private to the caller.
public typealias MyMeetMarksRequest = Request<Empty, [MeetMarkedMember]>

extension MyMeetMarksRequest {

    /// Everyone the caller has marked. Private to the caller, and a row says nothing
    /// about whether the other member marked back.
    public static var myMeetMarks: Self {
        .init(method: .post)
    }
}
