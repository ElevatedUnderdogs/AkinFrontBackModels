//
//  VenueLookupRoutes.swift
//  AkinFrontBackModels
//
//  The server asks Google Places for the app so the key never leaves the server.
//  The responses are the subset of Google's fields the server's field masks request.
//

import Foundation
import StrongContractClient

// MARK: - Details

/// - Parameter placeId: Google's place identifier, without the `places/` prefix.
public struct VenueDetailsPayload: Codable, Hashable, Sendable {
    public let placeId: String

    public init(placeId: String) {
        self.placeId = placeId
    }
}
