//
//  ReviewedFlagRequests.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP34 items 0.F3a to 0.F3d and DR3. The GL29 feature flags, resolved by the server.
//

import Foundation
import StrongContractClient
/// Every GL29 flag as it resolves for the signed in member.
public typealias ResolvedFeatureFlagsRequest = Request<Empty, [ResolvedFlag]>

extension ResolvedFeatureFlagsRequest {

    /// Read the resolved flags for the caller. Any signed in member may read their own.
    public static var resolvedFeatureFlags: Self {
        .init(method: .post)
    }
}
