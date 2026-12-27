import Foundation
import StrongContractClient

public typealias SetVenuePreferencesRequest = Request<SetVenuePreferencesPayload, VenueExclusionWarning>
extension SetVenuePreferencesRequest {
    public static var setVenuePreferences: Self { .init(method: .post) }
}
