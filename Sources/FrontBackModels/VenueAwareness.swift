//
//  VenueAwareness.swift
//  AkinFrontBackModels
//
//  Created for VENUE_PARTNERSHIP_GOAL_LOOP.md Phase 3 on 8/14/26.
//  Copyright © 2026 ElevatedUnderdogs. All rights reserved.
//

import Foundation

// MARK: - Awareness state

/// How much a venue already knows about Map Mates.
///
/// This lives in the shared models package rather than on the server because the
/// client renders the suppression reason, and a client that cannot name the state
/// would have to pattern match on prose.
///
/// The states are ordered by how much the venue knows, not by how the app feels
/// about them. `declined` is a venue that heard the introduction and said no, which
/// is more knowledge than `unaware`, not less.
public enum VenueAwarenessState: String, Codable, Sendable, Hashable, CaseIterable {

    /// Nobody has introduced Map Mates to this venue, as far as the server knows.
    case unaware

    /// At least one customer has been shown the introduction card for this venue.
    /// The venue may or may not actually have been spoken to: showing the card
    /// spends the budget either way, because the venue may have been pitched
    /// regardless of whether anybody reported it.
    case pitched

    /// The venue knows what Map Mates is. Reached by a customer reporting that the
    /// staff already knew, or by a receptive conversation that did not end in a join.
    case aware

    /// The venue is participating: somebody there has generated a referral code.
    case engaged

    /// The venue heard the introduction and did not want it.
    case declined
}
