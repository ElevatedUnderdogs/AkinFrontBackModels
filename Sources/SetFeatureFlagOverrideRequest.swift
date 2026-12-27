//
//  ReviewedFlagRequests.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP34 items 0.F3a to 0.F3d and DR3. The GL29 feature flags, resolved by the server.
//

import Foundation
import StrongContractClient
/// Set or clear the caller's OWN override.
public typealias SetFeatureFlagOverrideRequest = Request<FeatureFlagSettingPayload, [ResolvedFlag]>

extension SetFeatureFlagOverrideRequest {

    /// Set or clear one flag for the caller alone.
    ///
    /// Any signed in member may change their own, because it only ever affects what they see, and
    /// that is what makes 0.F3c checkable: one generated account sets an override and a second one
    /// is unaffected.
    public static var setFeatureFlagOverride: Self {
        .init(method: .post)
    }
}
