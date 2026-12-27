//
//  ReviewedFlagRequests.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP34 items 0.F3a to 0.F3d and DR3. The GL29 feature flags, resolved by the server.
//

import Foundation
import StrongContractClient
/// Set or clear the value this SERVER carries, for everybody.
public typealias SetServerFeatureFlagRequest = Request<FeatureFlagSettingPayload, [ResolvedFlag]>

extension SetServerFeatureFlagRequest {

    /// Set or clear one flag for every member on this server.
    ///
    /// Allowed only for accounts the server marks as debug capable. A route that changes what
    /// every member sees cannot be open to every member, and the authorization is checked on the
    /// server rather than hidden behind a client that does not draw the control: a client is not
    /// a permission.
    public static var setServerFeatureFlag: Self {
        .init(method: .post)
    }
}
