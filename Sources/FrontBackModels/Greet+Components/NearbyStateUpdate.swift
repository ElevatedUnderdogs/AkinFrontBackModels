//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 9/19/25.
//

import Foundation
/// A single member's live state, addressed to one recipient.
///
/// The recipient matters. `frozenByViewer` and
/// `viewerReservationPosition` inside `interaction` are answers to
/// "what does THIS person see", so the server resolves them per
/// recipient before sending rather than broadcasting one shared blob.
public struct NearbyStateUpdate: Codable, Hashable, Equatable, Sendable {

    /// The member whose state changed.
    public let userID: UUID

    /// Their new state, from the recipient's perspective.
    public let interaction: NearbyInteractionState

    /// When the server produced this update. A client that receives
    /// two updates out of order keeps the later one, which happens
    /// often enough at the end of a freeze, where the expiry sweep
    /// and a fresh greet can land within the same second.
    public let observedAt: Date

    public init(userID: UUID, interaction: NearbyInteractionState, observedAt: Date = Date()) {
        self.userID = userID
        self.interaction = interaction
        self.observedAt = observedAt
    }
}
