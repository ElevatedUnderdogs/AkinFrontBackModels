import Foundation
import StrongContractClient

/// Reading a member's own notification preferences.
public typealias SubscribeNotificationPreferencesRequest =
    Request<Empty, SubscribeNotificationPreferences>

extension SubscribeNotificationPreferencesRequest {

    /// What this member has switched off. The caller is the member: there is no other member's
    /// preferences to ask for, and no payload that could name one.
    public static var subscribeNotificationPreferences: Self {
        .init(method: .post)
    }

    /// The same route under its retired path, because a path here IS this property's own
    /// name and the shipped App Store app asks for the old one.
    ///
    /// GOAL_LOOP37 decision D5. Build 29's rename moved every Swift name from follow to
    /// subscribe, which moved this path with it, and the binary already on members' phones
    /// cannot be recompiled: without this accessor the server stops serving a route that is
    /// still being called, and a member's notification preferences screen 404s. The server
    /// registers both and they resolve to the same handler.
    ///
    /// REMOVE IT when no build in the field still asks for it, and not before.
    public static var followNotificationPreferences: Self {
        .init(method: .post)
    }
}
