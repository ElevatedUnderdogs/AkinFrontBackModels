import Foundation
import StrongContractClient

public typealias TrackEventsRequest = Request<Events, StandardPostResponse>
extension TrackEventsRequest {
    /// Used to track user activity for the purpose of `UX`. And to understand how users are
    /// interacting and using the app.
    /// See `class Tracking {`. You can add events, and then update the server side by pinging
    /// this `Request`
    public static var trackEvents: Self {
        .init(method: .post, assertHasAccessToken: false)
    }
}
