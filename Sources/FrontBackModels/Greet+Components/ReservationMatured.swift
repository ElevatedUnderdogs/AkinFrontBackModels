//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 9/19/25.
//

import Foundation
/// A matured reservation, delivered to the person who placed it.
///
/// Both sides get one of these, so both are carried into the greet
/// screen and can still decline in the moment. The product brief is
/// explicit about that: "the UI should take them to the greetView
/// (choice cells structure) so that user A and B can still decide
/// whether to opt in on that moment."
public struct ReservationMatured: Codable, Hashable, Equatable, Sendable {

    /// The other party.
    public let otherUserID: UUID

    /// Their display name, so the arriving screen can name them
    /// without a lookup round trip.
    public let otherUserName: String

    /// `true` when the recipient is the one who placed the
    /// reservation, `false` when the recipient is the person who was
    /// reserved. The two sides need different opening copy.
    public let recipientPlacedTheReservation: Bool

    public init(otherUserID: UUID, otherUserName: String, recipientPlacedTheReservation: Bool) {
        self.otherUserID = otherUserID
        self.otherUserName = otherUserName
        self.recipientPlacedTheReservation = recipientPlacedTheReservation
    }
}
