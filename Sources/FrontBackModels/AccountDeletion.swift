//
//  AccountDeletion.swift
//  AkinFrontBackModels
//
//  The account deletion contract, stated once and shared by the app and the
//  server so neither has to reach into the other to know what deletion means.
//

import Foundation

/// What the app sends to ask for its own account to be erased.
///
/// The confirmation phrase travels with the request rather than being checked
/// only in the user interface, so a request assembled anywhere else still has to
/// carry the deliberate act with it. `Self.requiredConfirmation` is the single
/// place that phrase is defined, so the screen that asks for it and the server
/// that checks it cannot drift apart.
public struct AccountDeletionRequest: Codable, Sendable, Equatable {

    /// The exact word the person typed to confirm.
    public let confirmation: String

    /// Why they are leaving, if they chose to say. Never required, never a gate.
    ///
    /// Guideline 5.1.1(v) is about the account being deletable, so nothing here
    /// may stand between the request and the deletion. This is optional in the
    /// type as well as in the interface so the compiler enforces that.
    public let reason: String?

    /// The phrase the confirmation must match, defined once for both sides.
    public static let requiredConfirmation: String = "DELETE"

    public init(confirmation: String, reason: String? = nil) {
        self.confirmation = confirmation
        self.reason = reason
    }

    /// Whether this request carries the deliberate act, ignoring case and
    /// surrounding whitespace so a keyboard's autocapitalization or a trailing
    /// space cannot deny someone their own deletion.
    public var isConfirmed: Bool {
        confirmation.trimmingCharacters(in: .whitespacesAndNewlines)
            .caseInsensitiveCompare(Self.requiredConfirmation) == .orderedSame
    }
}
