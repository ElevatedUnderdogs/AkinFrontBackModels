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

/// Encodes and decodes Physical QR payloads the way the server already does:
/// `useDefaultKeys` and `.iso8601`.
public enum PhysicalQRJSON {
    public static var encoder: JSONEncoder {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        encoder.keyEncodingStrategy = .useDefaultKeys
        encoder.outputFormatting = [.sortedKeys, .withoutEscapingSlashes]
        return encoder
    }

    public static var decoder: JSONDecoder {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        decoder.keyDecodingStrategy = .useDefaultKeys
        return decoder
    }
}

/// Body of `GET /api/physicalQR/<code>/resolve`. HTTP 200 for every known status.
public struct PhysicalQRResolveResponse: Codable, Sendable, Equatable, Hashable {
    public let code: String
    public let status: String
    public let materialType: String?
    public let venueID: String?
    public let venueInternalID: String?
    public let venueName: String?
    public let advertInstanceID: String?
    public let referrerName: String?

    public init(
        code: String,
        status: String,
        materialType: String?,
        venueID: String?,
        venueInternalID: String?,
        venueName: String?,
        advertInstanceID: String?,
        referrerName: String?
    ) {
        self.code = code
        self.status = status
        self.materialType = materialType
        self.venueID = venueID
        self.venueInternalID = venueInternalID
        self.venueName = venueName
        self.advertInstanceID = advertInstanceID
        self.referrerName = referrerName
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
            referrerName: nil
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
            referrerName: nil
        )
    }
}

/// Body of `GET /api/admin/physicalQR/me`.
public struct PhysicalQRAdminMeResponse: Codable, Sendable, Equatable, Hashable {
    public let isAdmin: Bool
    public let adminID: String

    public init(isAdmin: Bool, adminID: String) {
        self.isAdmin = isAdmin
        self.adminID = adminID
    }
}

/// One venue near the admin, as `GET /api/admin/physicalQR/venues/nearby` returns it.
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

/// Body of `GET /api/admin/physicalQR/venues/nearby`.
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

/// Body of `POST /api/admin/physicalQR/venues/upsert`.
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

    public init(
        code: String,
        status: String,
        materialType: String,
        venueID: UUID?,
        venueName: String?,
        advertInstanceID: UUID?,
        assignedAt: Date?,
        scanCount: Int
    ) {
        self.code = code
        self.status = status
        self.materialType = materialType
        self.venueID = venueID
        self.venueName = venueName
        self.advertInstanceID = advertInstanceID
        self.assignedAt = assignedAt
        self.scanCount = scanCount
    }
}

/// Body of `GET /api/admin/physicalQR/venues/<venueID>/codes`.
public struct PhysicalQRVenueCodesResponse: Codable, Sendable, Equatable, Hashable {
    public let codes: [PhysicalQRVenueCodeRow]

    public init(codes: [PhysicalQRVenueCodeRow]) {
        self.codes = codes
    }
}

/// Body of `POST /api/admin/physicalQR/codes/<code>/assign`.
public struct PhysicalQRAssignRequest: Codable, Sendable, Equatable, Hashable {
    public let venueInternalID: UUID
    public let materialType: String?
    public let latitude: Double?
    public let longitude: Double?
    public let confirmReassign: Bool?

    public init(
        venueInternalID: UUID,
        materialType: String?,
        latitude: Double?,
        longitude: Double?,
        confirmReassign: Bool?
    ) {
        self.venueInternalID = venueInternalID
        self.materialType = materialType
        self.latitude = latitude
        self.longitude = longitude
        self.confirmReassign = confirmReassign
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

    public init(
        code: String,
        status: String,
        materialType: String,
        venueInternalID: UUID,
        venueGooglePlaceID: String,
        venueName: String,
        advertInstanceID: UUID,
        alreadyAssignedToSameVenue: Bool
    ) {
        self.code = code
        self.status = status
        self.materialType = materialType
        self.venueInternalID = venueInternalID
        self.venueGooglePlaceID = venueGooglePlaceID
        self.venueName = venueName
        self.advertInstanceID = advertInstanceID
        self.alreadyAssignedToSameVenue = alreadyAssignedToSameVenue
    }
}

/// HTTP 409 body when a code is already assigned to a different venue.
public struct PhysicalQRAssignConflictResponse: Codable, Sendable, Equatable, Hashable, Error {
    public let error: Bool
    public let reason: String
    public let existingVenueID: UUID
    public let existingVenueName: String
    public let assignedAt: Date?

    public init(
        error: Bool,
        reason: String,
        existingVenueID: UUID,
        existingVenueName: String,
        assignedAt: Date?
    ) {
        self.error = error
        self.reason = reason
        self.existingVenueID = existingVenueID
        self.existingVenueName = existingVenueName
        self.assignedAt = assignedAt
    }
}

/// Body of `POST /api/admin/physicalQR/codes/<code>/reassign`.
public struct PhysicalQRReassignRequest: Codable, Sendable, Equatable, Hashable {
    public let toVenueInternalID: UUID
    public let reason: String?
    public let latitude: Double?
    public let longitude: Double?

    public init(
        toVenueInternalID: UUID,
        reason: String?,
        latitude: Double?,
        longitude: Double?
    ) {
        self.toVenueInternalID = toVenueInternalID
        self.reason = reason
        self.latitude = latitude
        self.longitude = longitude
    }
}

/// Optional reason body for unassign and revoke.
public struct PhysicalQRReasonRequest: Codable, Sendable, Equatable, Hashable {
    public let reason: String?

    public init(reason: String?) {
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
