//
//  AccountDeletion.swift
//  AkinFrontBackModels
//
//  The account deletion contract, stated once and shared by the app and the
//  server so neither has to reach into the other to know what deletion means.
//

import Foundation

/// What the server answers, in enough detail for the app to prove it happened.
///
/// The counts are here because Apple's rule is that the data is erased, not that
/// the account is switched off, and a person is entitled to see which of their
/// records went. They also give the app something concrete to show instead of a
/// bare "done", and they give the automated test something to assert on.
public struct AccountDeletionResult: Codable, Sendable, Equatable {

    /// True when no user row, and nothing owned by that user, remains.
    public let deleted: Bool

    /// The account that was erased, echoed back so a client cannot mistake this
    /// for a response about somebody else.
    public let userID: UUID

    /// Rows removed, keyed by the table they came from.
    ///
    /// Kept as an ordinary dictionary rather than a fixed set of fields so that
    /// adding a table to the purge does not require a wire format change.
    public let removedRecordCounts: [String: Int]

    /// Stored images evicted from the file store.
    public let removedImageCount: Int

    /// When the erasure completed, from the server's clock.
    public let deletedAt: Date

    public init(
        deleted: Bool,
        userID: UUID,
        removedRecordCounts: [String: Int],
        removedImageCount: Int,
        deletedAt: Date
    ) {
        self.deleted = deleted
        self.userID = userID
        self.removedRecordCounts = removedRecordCounts
        self.removedImageCount = removedImageCount
        self.deletedAt = deletedAt
    }

    /// Every row this deletion removed, across every table.
    public var totalRemovedRecords: Int {
        removedRecordCounts.values.reduce(0, +)
    }
}
