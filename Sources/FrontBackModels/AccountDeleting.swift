//
//  AccountDeletion.swift
//  AkinFrontBackModels
//
//  The account deletion contract, stated once and shared by the app and the
//  server so neither has to reach into the other to know what deletion means.
//

import Foundation

/// Anything that can delete the signed-in account.
///
/// The app depends on this rather than on a networking type, so the deletion
/// screen can be driven by a stub in a test without a server, and the real
/// implementation can be swapped without the screen knowing.
public protocol AccountDeleting {

    /// Erase the signed-in account and everything it owns.
    ///
    /// - Throws: `AccountDeletionError`, never an unlabelled error, so a caller
    ///   always has a message naming the cause and the fix.
    func deleteAccount(_ request: AccountDeletionRequest) async throws -> AccountDeletionResult
}
