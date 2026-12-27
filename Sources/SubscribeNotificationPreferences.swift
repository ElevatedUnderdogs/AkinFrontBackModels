import Foundation

/// Which kinds of subscription notification one member wants, across their whole list.
///
/// GOAL_LOOP34 item B4. This is a different decision from muting, which is about one person or
/// one questionnaire: `FollowingListView.html` draws the sentence "across your whole list" over
/// the list precisely because the place to change a REASON is not a row.
///
/// THE DISABLED ONES TRAVEL, not all four with a flag each. Every reason is on unless the member
/// has said otherwise, so the empty array is the state a member who has never opened the screen
/// is in, and a reason added to `NotificationReason` later is on by default for everybody rather
/// than silently off for whoever answered before it existed.
public struct SubscribeNotificationPreferences: Codable, Hashable, Equatable, Sendable {

    /// The reasons this member has switched off.
    public let disabledReasons: [NotificationReason]

    public init(disabledReasons: [NotificationReason]) {
        self.disabledReasons = disabledReasons
    }

    /// Whether this member wants to be told for this reason.
    public func isEnabled(_ reason: NotificationReason) -> Bool {
        disabledReasons.contains(reason) == false
    }
}
