//
//  NearbyDispatchRequests.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 8/10/26.
//
//  The request contracts for the nearby list's meet up dispatch features:
//  freeze, availability pause, reservations, and choose for me. They live in
//  their own file rather than at the end of `StrongContractClient.Request.swift`
//  because that file is already nine hundred lines of unrelated endpoints, and
//  these five belong together.
//
//  Every `Request` here takes its path from `#function`, which is the static
//  property's own name, so the client's call site and the server's
//  `register(app:handler:)` cannot drift apart without failing to compile.
//

import Foundation
import StrongContractClient

// MARK: - Freeze

/// Ask the server to place, extend, or release a short exclusive hold on one
/// nearby member.
public struct FreezeNearbyUserPayload: Codable, Hashable, Equatable, Sendable {

    /// The member being frozen.
    public let targetUserID: UUID

    /// Requested hold in seconds. The server clamps this to
    /// ``NearbyDispatchDefaults/freezeMaximumSeconds``, so a client cannot buy
    /// itself an hour of exclusivity by sending a large number.
    public let seconds: Int

    /// `true` ends the viewer's own standing freeze early. `seconds` is ignored
    /// when this is set.
    public let release: Bool

    public init(targetUserID: UUID, seconds: Int = NearbyDispatchDefaults.freezeSeconds, release: Bool = false) {
        self.targetUserID = targetUserID
        self.seconds = seconds
        self.release = release
    }
}
