import Foundation
import StrongContractClient

/// The whole set comes back, for the reason the questionnaire switch above returns its own state:
/// a screen that redraws from what the server now holds cannot drift from it.
public typealias SetSubscribeNotificationPreferenceRequest =  // swiftlint:disable:this type_name
    Request<SetSubscribeNotificationPreferencePayload, SubscribeNotificationPreferences>

extension SetSubscribeNotificationPreferenceRequest {

    /// Turns one kind of notification on or off for this member, everywhere.
    public static var setSubscribeNotificationPreference: Self {
        .init(method: .post)
    }

    /// The same route under its retired path, for the reason given on
    /// ``SubscribeNotificationPreferencesRequest/followNotificationPreferences``: the path is
    /// this property's name, and the shipped App Store app sends the follow spelling.
    ///
    /// REMOVE IT when no build in the field still asks for it, and not before.
    public static var setFollowNotificationPreference: Self {
        .init(method: .post)
    }
}
