//
//  PublicLinkResolve.swift
//  AkinFrontBackModels
//

import Foundation

/// Outcome of resolving a public Map Mates link on the server.
public enum PublicLinkResolveStatus: String, Codable, Equatable, Sendable {
    case resolved
    case unassigned
    case revoked
    case notFound
    case unsupported
}

/// Request body for resolving any `PublicLink` (`/<kind>/<code>`).
public struct PublicLinkResolvePayload: Codable, Equatable, Sendable {
    public let kind: PublicLinkKind
    public let code: String

    public init(kind: PublicLinkKind, code: String) {
        self.kind = kind
        self.code = code
    }
}

/// Response body for resolving any `PublicLink`.
public struct PublicLinkResolveResponse: Codable, Equatable, Sendable {
    public let kind: PublicLinkKind
    public let status: PublicLinkResolveStatus
    public let venueGooglePlaceIdentifier: String?
    public let venueName: String?
    public let advertInstanceIdentifier: UUID?
    public let clientCorrelationIdentifier: String?
    public let referrerName: String?

    public init(
        kind: PublicLinkKind,
        status: PublicLinkResolveStatus,
        venueGooglePlaceIdentifier: String? = nil,
        venueName: String? = nil,
        advertInstanceIdentifier: UUID? = nil,
        clientCorrelationIdentifier: String? = nil,
        referrerName: String? = nil
    ) {
        self.kind = kind
        self.status = status
        self.venueGooglePlaceIdentifier = venueGooglePlaceIdentifier
        self.venueName = venueName
        self.advertInstanceIdentifier = advertInstanceIdentifier
        self.clientCorrelationIdentifier = clientCorrelationIdentifier
        self.referrerName = referrerName
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        kind = try container.decode(PublicLinkKind.self, forKey: .kind)
        status = try container.decode(PublicLinkResolveStatus.self, forKey: .status)
        venueGooglePlaceIdentifier = try container.decodeIfPresent(
            String.self, forKey: .venueGooglePlaceIdentifier
        )
        venueName = try container.decodeIfPresent(String.self, forKey: .venueName)
        advertInstanceIdentifier = try container.decodeIfPresent(
            UUID.self, forKey: .advertInstanceIdentifier
        )
        clientCorrelationIdentifier = try container.decodeIfPresent(
            String.self, forKey: .clientCorrelationIdentifier
        )
        referrerName = try container.decodeIfPresent(String.self, forKey: .referrerName)
    }
}
