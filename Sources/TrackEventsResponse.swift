import Foundation

// Response model for `track(events:)` API call
public struct TrackEventsResponse: Codable {
    public var success: Bool
    public var trackedEventsCount: Int?

    public init(success: Bool, trackedEventsCount: Int? = nil) {
        self.success = success
        self.trackedEventsCount = trackedEventsCount
    }
}
