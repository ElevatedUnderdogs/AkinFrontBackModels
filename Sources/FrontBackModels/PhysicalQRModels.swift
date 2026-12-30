//
//  PhysicalQRModels.swift
//  AkinFrontBackModels
//
//  Wire types for the physical QR API shared by akin (iOS + App Clip) and
//  akin-server-side. Physical QR JSON uses default camelCase keys and ISO-8601
//  dates, matching the property names below rather than the snake_case conversion
//  the rest of the shared models use.
//

import Foundation

public extension JSONEncoder {

    /// ISO-8601 dates, default keys, sorted keys, and unescaped slashes.
    static var iso8601SortedWithoutSlashes: JSONEncoder {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        encoder.keyEncodingStrategy = .useDefaultKeys
        encoder.outputFormatting = [.sortedKeys, .withoutEscapingSlashes]
        return encoder
    }
}

public extension JSONDecoder {

    /// ISO-8601 dates and default keys.
    static var iso8601: JSONDecoder {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        decoder.keyDecodingStrategy = .useDefaultKeys
        return decoder
    }
}

/// The printed code the App Clip asks the server to resolve.
public struct PhysicalQRResolvePayload: Codable, Sendable, Equatable, Hashable {
    public let code: String

    public init(code: String) {
        self.code = code
    }
}

/// Result of resolving one printed physical code. HTTP 200 for every known status.
public struct PhysicalQRResolveResponse: Codable, Sendable, Equatable, Hashable {
    public let code: String
    public let status: String
    public let materialType: String?
    public let venueID: String?
    public let venueInternalID: String?
    public let venueName: String?
    public let advertInstanceID: String?
    public let referrerName: String?
    /// The person's own words for the material, when `materialType` is `other`. `nil` otherwise or from older servers.
    public let materialNote: String?
    /// Whether the signed-in account that asked may move this code: an admin, or the person who assigned it.
    /// `nil` when the request carried no account, or from a server that predates the flag.
    public let canMove: Bool?
    /// Whether the signed-in account may remove this code from its venue (unassign): an admin, or the person
    /// who assigned it. `nil` from a server that predates the flag; callers then fall back to `canMove`.
    public let canUnassign: Bool?
    /// When the current placement was made. `nil` when the code is not placed, or from an older server.
    public let assignedAt: Date?
    /// The placed venue's street address. `nil` when the code is not placed, or from an older server.
    public let venueAddress: String?
    /// Whether the signed-in account that asked made the current placement. `nil` when the request carried
    /// no account, or from an older server. Never names another account.
    public let assignedByViewer: Bool?

    public init(
        code: String,
        status: String,
        materialType: String?,
        venueID: String?,
        venueInternalID: String?,
        venueName: String?,
        advertInstanceID: String?,
        referrerName: String?,
        materialNote: String? = nil,
        canMove: Bool? = nil,
        canUnassign: Bool? = nil,
        assignedAt: Date? = nil,
        venueAddress: String? = nil,
        assignedByViewer: Bool? = nil
    ) {
        self.code = code
        self.status = status
        self.materialType = materialType
        self.venueID = venueID
        self.venueInternalID = venueInternalID
        self.venueName = venueName
        self.advertInstanceID = advertInstanceID
        self.referrerName = referrerName
        self.materialNote = materialNote
        self.canMove = canMove
        self.canUnassign = canUnassign
        self.assignedAt = assignedAt
        self.venueAddress = venueAddress
        self.assignedByViewer = assignedByViewer
    }

    /// A code the inventory does not know.
    public static func unknown(code: String) -> PhysicalQRResolveResponse {
        PhysicalQRResolveResponse(
            code: code,
            status: "unknown",
            materialType: nil,
            venueID: nil,
            venueInternalID: nil,
            venueName: nil,
            advertInstanceID: nil,
            referrerName: nil,
            materialNote: nil,
            canMove: nil
        )
    }

    /// A minted or revoked code that is not currently assigned to a venue.
    public static func inactive(
        code: String,
        status: String,
        materialType: String?
    ) -> PhysicalQRResolveResponse {
        PhysicalQRResolveResponse(
            code: code,
            status: status,
            materialType: materialType,
            venueID: nil,
            venueInternalID: nil,
            venueName: nil,
            advertInstanceID: nil,
            referrerName: nil,
            materialNote: nil,
            canMove: nil
        )
    }
}

/// Location and optional filters for nearby venue lookup.
public struct PhysicalQRNearbyVenuesPayload: Codable, Sendable, Equatable, Hashable {
    public let latitude: Double
    public let longitude: Double
    public let query: String?
    public let radiusMeters: Double?
    public let limit: Int?

    public init(
        latitude: Double,
        longitude: Double,
        query: String? = nil,
        radiusMeters: Double? = nil,
        limit: Int? = nil
    ) {
        self.latitude = latitude
        self.longitude = longitude
        self.query = query
        self.radiusMeters = radiusMeters
        self.limit = limit
    }
}

/// One venue near the admin.
public struct PhysicalQRNearbyVenue: Codable, Sendable, Equatable, Hashable, Identifiable {
    public let id: UUID
    public let name: String
    public let address: String
    public let latitude: Double
    public let longitude: Double
    public let distanceMeters: Double
    public let googlePlaceID: String?
    public let awarenessState: String
    public let activeCodeCount: Int

    public init(
        id: UUID,
        name: String,
        address: String,
        latitude: Double,
        longitude: Double,
        distanceMeters: Double,
        googlePlaceID: String?,
        awarenessState: String,
        activeCodeCount: Int
    ) {
        self.id = id
        self.name = name
        self.address = address
        self.latitude = latitude
        self.longitude = longitude
        self.distanceMeters = distanceMeters
        self.googlePlaceID = googlePlaceID
        self.awarenessState = awarenessState
        self.activeCodeCount = activeCodeCount
    }
}

/// Venues near the admin.
public struct PhysicalQRNearbyVenuesResponse: Codable, Sendable, Equatable, Hashable {
    public let venues: [PhysicalQRNearbyVenue]

    public init(venues: [PhysicalQRNearbyVenue]) {
        self.venues = venues
    }
}

/// The venue record returned after an upsert.
public struct PhysicalQRVenuePayload: Codable, Sendable, Equatable, Hashable, Identifiable {
    public let id: UUID
    public let name: String
    public let address: String
    public let latitude: Double
    public let longitude: Double
    public let googlePlaceID: String?
    public let awarenessState: String

    public init(
        id: UUID,
        name: String,
        address: String,
        latitude: Double,
        longitude: Double,
        googlePlaceID: String?,
        awarenessState: String
    ) {
        self.id = id
        self.name = name
        self.address = address
        self.latitude = latitude
        self.longitude = longitude
        self.googlePlaceID = googlePlaceID
        self.awarenessState = awarenessState
    }
}

/// Creates or updates a venue the admin is standing at.
public struct PhysicalQRVenueUpsertRequest: Codable, Sendable, Equatable, Hashable {
    public let name: String
    public let address: String
    public let latitude: Double
    public let longitude: Double
    public let googlePlaceID: String?

    public init(
        name: String,
        address: String,
        latitude: Double,
        longitude: Double,
        googlePlaceID: String?
    ) {
        self.name = name
        self.address = address
        self.latitude = latitude
        self.longitude = longitude
        self.googlePlaceID = googlePlaceID
    }
}

/// Body of a successful venue upsert.
public struct PhysicalQRVenueUpsertResponse: Codable, Sendable, Equatable, Hashable {
    public let venue: PhysicalQRVenuePayload

    public init(venue: PhysicalQRVenuePayload) {
        self.venue = venue
    }
}

/// Names the venue whose assigned codes should be listed.
public struct PhysicalQRVenueCodesPayload: Codable, Sendable, Equatable, Hashable {
    public let venueID: UUID

    public init(venueID: UUID) {
        self.venueID = venueID
    }
}

/// One physical code assigned to a venue.
public struct PhysicalQRVenueCodeRow: Codable, Sendable, Equatable, Hashable {
    public let code: String
    public let status: String
    public let materialType: String
    public let venueID: UUID?
    public let venueName: String?
    public let advertInstanceID: UUID?
    public let assignedAt: Date?
    public let scanCount: Int
    /// The person's own words for the material, when `materialType` is `other`. `nil` otherwise or from older servers.
    public let materialNote: String?
    /// Whether the signed-in account may move this code: an admin, or the person who assigned it.
    /// `nil` from a server that predates the flag; callers then fall back to the account's `canReassign`.
    public let canMove: Bool?
    /// Whether the signed-in account may remove this code from its venue (unassign): an admin, or the person
    /// who assigned it. `nil` from a server that predates the flag; callers then fall back to `canMove`.
    public let canUnassign: Bool?

    public init(
        code: String,
        status: String,
        materialType: String,
        venueID: UUID?,
        venueName: String?,
        advertInstanceID: UUID?,
        assignedAt: Date?,
        scanCount: Int,
        materialNote: String? = nil,
        canMove: Bool? = nil,
        canUnassign: Bool? = nil
    ) {
        self.code = code
        self.status = status
        self.materialType = materialType
        self.venueID = venueID
        self.venueName = venueName
        self.advertInstanceID = advertInstanceID
        self.assignedAt = assignedAt
        self.scanCount = scanCount
        self.materialNote = materialNote
        self.canMove = canMove
        self.canUnassign = canUnassign
    }
}

/// Codes currently assigned to one venue.
public struct PhysicalQRVenueCodesResponse: Codable, Sendable, Equatable, Hashable {
    public let codes: [PhysicalQRVenueCodeRow]

    public init(codes: [PhysicalQRVenueCodeRow]) {
        self.codes = codes
    }
}

/// Assigns one physical code to a venue.
public struct PhysicalQRAssignRequest: Codable, Sendable, Equatable, Hashable {
    public let code: String
    public let venueInternalID: UUID
    public let materialType: String?
    public let latitude: Double?
    public let longitude: Double?
    public let confirmReassign: Bool?
    /// The person's own words for the material, used only when `materialType` is `other`.
    /// Added after the other fields; a body without it decodes with `nil`.
    public let materialNote: String?

    public init(
        code: String,
        venueInternalID: UUID,
        materialType: String?,
        latitude: Double?,
        longitude: Double?,
        confirmReassign: Bool?,
        materialNote: String? = nil
    ) {
        self.code = code
        self.venueInternalID = venueInternalID
        self.materialType = materialType
        self.latitude = latitude
        self.longitude = longitude
        self.confirmReassign = confirmReassign
        self.materialNote = materialNote
    }
}

/// Body of a successful assign.
public struct PhysicalQRAssignResponse: Codable, Sendable, Equatable, Hashable {
    public let code: String
    public let status: String
    public let materialType: String
    public let venueInternalID: UUID
    public let venueGooglePlaceID: String
    public let venueName: String
    public let advertInstanceID: UUID
    public let alreadyAssignedToSameVenue: Bool
    /// The person's own words for the material, when `materialType` is `other`. `nil` otherwise or from older servers.
    public let materialNote: String?

    public init(
        code: String,
        status: String,
        materialType: String,
        venueInternalID: UUID,
        venueGooglePlaceID: String,
        venueName: String,
        advertInstanceID: UUID,
        alreadyAssignedToSameVenue: Bool,
        materialNote: String? = nil
    ) {
        self.code = code
        self.status = status
        self.materialType = materialType
        self.venueInternalID = venueInternalID
        self.venueGooglePlaceID = venueGooglePlaceID
        self.venueName = venueName
        self.advertInstanceID = advertInstanceID
        self.alreadyAssignedToSameVenue = alreadyAssignedToSameVenue
        self.materialNote = materialNote
    }
}

/// HTTP 409 body when a code is already assigned to a different venue.
public struct PhysicalQRAssignConflictResponse: Codable, Sendable, Equatable, Hashable, Error {
    public let error: Bool
    public let reason: String
    public let existingVenueID: UUID
    public let existingVenueName: String
    public let assignedAt: Date?
    /// Whether the signed-in account may move this code here: an admin, or the person who assigned it.
    /// `nil` from a server that predates the flag; callers then fall back to the account's `canReassign`.
    public let canMove: Bool?

    public init(
        error: Bool,
        reason: String,
        existingVenueID: UUID,
        existingVenueName: String,
        assignedAt: Date?,
        canMove: Bool? = nil
    ) {
        self.error = error
        self.reason = reason
        self.existingVenueID = existingVenueID
        self.existingVenueName = existingVenueName
        self.assignedAt = assignedAt
        self.canMove = canMove
    }
}

/// Moves an assigned code to a different venue.
public struct PhysicalQRReassignRequest: Codable, Sendable, Equatable, Hashable {
    public let code: String
    public let toVenueInternalID: UUID
    public let reason: String?
    public let latitude: Double?
    public let longitude: Double?

    public init(
        code: String,
        toVenueInternalID: UUID,
        reason: String?,
        latitude: Double?,
        longitude: Double?
    ) {
        self.code = code
        self.toVenueInternalID = toVenueInternalID
        self.reason = reason
        self.latitude = latitude
        self.longitude = longitude
    }
}

/// Clears a code's venue assignment.
public struct PhysicalQRUnassignRequest: Codable, Sendable, Equatable, Hashable {
    public let code: String
    public let reason: String?

    public init(code: String, reason: String? = nil) {
        self.code = code
        self.reason = reason
    }
}

/// Revokes a physical code so it can no longer resolve to a venue.
public struct PhysicalQRRevokeRequest: Codable, Sendable, Equatable, Hashable {
    public let code: String
    public let reason: String?

    public init(code: String, reason: String? = nil) {
        self.code = code
        self.reason = reason
    }
}

/// Body of a successful reassign, unassign, or revoke.
public struct PhysicalQRMutationResponse: Codable, Sendable, Equatable, Hashable {
    public let code: String
    public let status: String
    public let materialType: String
    public let venueInternalID: UUID?
    public let advertInstanceID: UUID?

    public init(
        code: String,
        status: String,
        materialType: String,
        venueInternalID: UUID?,
        advertInstanceID: UUID?
    ) {
        self.code = code
        self.status = status
        self.materialType = materialType
        self.venueInternalID = venueInternalID
        self.advertInstanceID = advertInstanceID
    }
}
