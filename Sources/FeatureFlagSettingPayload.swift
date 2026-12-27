//
//  ReviewedFlagRequests.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP34 items 0.F3a to 0.F3d and DR3. The GL29 feature flags, resolved by the server.
//

import Foundation
import StrongContractClient
/// Setting, or clearing, one flag at one scope.
///
/// `value` is OPTIONAL and nil means CLEAR, which is a different act from setting false. Clearing
/// an override hands the decision back to the next level down; setting false says this level has
/// decided. Without the distinction there is no way to undo an override at all, and the debug
/// screen's "clear" control would have to send `false` and lie about what it did.
public struct FeatureFlagSettingPayload: Codable, Hashable, Equatable, Sendable {

    public let flag: String
    public let value: Bool?

    public init(flag: String, value: Bool?) {
        self.flag = flag
        self.value = value
    }
}
