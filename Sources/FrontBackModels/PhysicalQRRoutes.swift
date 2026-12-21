//
//  PhysicalQRRoutes.swift
//  AkinFrontBackModels
//
//  Strong contracts for the physical QR HTTP surface. Paths are the routes
//  akin-server-side already registers, so the iOS client, the App Clip, and the
//  server share one declaration.
//
//  Nearby venues take query items on `baseComponents`. `Request` has no query
//  field, and putting `?` in `path` would be stored as a path segment.
//

import Foundation
import StrongContractClient

/// Path parameter names the server reads from Physical QR routes.
public enum PhysicalQRRouteParameter {
    public static let code = "code"
    public static let venueID = "venueID"
}

/// Query parameter names for `GET /api/admin/physicalQR/venues/nearby`.
public enum PhysicalQRNearbyVenuesQuery {
    public static let latitude = "lat"
    public static let longitude = "lng"
    public static let query = "q"
    public static let radiusMeters = "radiusMeters"
    public static let limit = "limit"
}

public typealias PhysicalQRResolveRequest = Request<Empty, PhysicalQRResolveResponse>
extension PhysicalQRResolveRequest {

    /// The route the server registers: `GET /api/physicalQR/:code/resolve`.
    public static var physicalQRResolveRoute: Self {
        .init(
            path: "api/physicalQR/:\(PhysicalQRRouteParameter.code)/resolve",
            method: .get,
            assertHasAccessToken: false
        )
    }

    /// Resolves one printed physical code. Unauthenticated: the App Clip has no account.
    public static func physicalQRResolve(code: String) -> Self {
        .init(
            path: "api/physicalQR/\(code)/resolve",
            method: .get,
            assertHasAccessToken: false
        )
    }
}

public typealias PhysicalQRAdminMeRequest = Request<Empty, PhysicalQRAdminMeResponse>
extension PhysicalQRAdminMeRequest {

    /// Whether the signed-in account is a physical QR admin.
    public static var physicalQRAdminMe: Self {
        .init(
            path: "api/admin/physicalQR/me",
            method: .get,
            assertHasAccessToken: true
        )
    }
}

public typealias PhysicalQRNearbyVenuesRequest = Request<Empty, PhysicalQRNearbyVenuesResponse>
extension PhysicalQRNearbyVenuesRequest {

    /// Venues near the admin, filtered by the same query names the server reads.
    ///
    /// `lat` and `lng` are required. `q`, `radiusMeters`, and `limit` are omitted
    /// when nil so the server can apply its defaults.
    public static func physicalQRNearbyVenues(
        latitude: Double,
        longitude: Double,
        query: String? = nil,
        radiusMeters: Double? = nil,
        limit: Int? = nil
    ) -> Self {
        var items = [
            URLQueryItem(name: PhysicalQRNearbyVenuesQuery.latitude, value: String(latitude)),
            URLQueryItem(name: PhysicalQRNearbyVenuesQuery.longitude, value: String(longitude)),
        ]
        if let query, query.isEmpty == false {
            items.append(URLQueryItem(name: PhysicalQRNearbyVenuesQuery.query, value: query))
        }
        if let radiusMeters {
            items.append(
                URLQueryItem(
                    name: PhysicalQRNearbyVenuesQuery.radiusMeters,
                    value: String(radiusMeters)
                )
            )
        }
        if let limit {
            items.append(URLQueryItem(name: PhysicalQRNearbyVenuesQuery.limit, value: String(limit)))
        }
        var components = defaultComponents
        components.queryItems = items
        return .init(
            path: "api/admin/physicalQR/venues/nearby",
            method: .get,
            baseComponents: components,
            assertHasAccessToken: true
        )
    }
}

public typealias PhysicalQRUpsertVenueRequest = Request<PhysicalQRVenueUpsertRequest, PhysicalQRVenueUpsertResponse>
extension PhysicalQRUpsertVenueRequest {

    /// Creates or updates a venue the admin is standing at.
    public static var physicalQRUpsertVenue: Self {
        .init(
            path: "api/admin/physicalQR/venues/upsert",
            method: .post,
            assertHasAccessToken: true
        )
    }
}

public typealias PhysicalQRVenueCodesRequest = Request<Empty, PhysicalQRVenueCodesResponse>
extension PhysicalQRVenueCodesRequest {

    /// The route the server registers: `GET /api/admin/physicalQR/venues/:venueID/codes`.
    public static var physicalQRVenueCodesRoute: Self {
        .init(
            path: "api/admin/physicalQR/venues/:\(PhysicalQRRouteParameter.venueID)/codes",
            method: .get,
            assertHasAccessToken: true
        )
    }

    /// Codes currently assigned to one venue.
    public static func physicalQRVenueCodes(venueID: UUID) -> Self {
        .init(
            path: "api/admin/physicalQR/venues/\(venueID.uuidString)/codes",
            method: .get,
            assertHasAccessToken: true
        )
    }
}

public typealias PhysicalQRAssignRequestContract = Request<PhysicalQRAssignRequest, PhysicalQRAssignResponse>
extension PhysicalQRAssignRequestContract {

    /// The route the server registers: `POST /api/admin/physicalQR/codes/:code/assign`.
    public static var physicalQRAssignRoute: Self {
        .init(
            path: "api/admin/physicalQR/codes/:\(PhysicalQRRouteParameter.code)/assign",
            method: .post,
            assertHasAccessToken: true
        )
    }

    /// Assigns one physical code to a venue.
    public static func physicalQRAssign(code: String) -> Self {
        .init(
            path: "api/admin/physicalQR/codes/\(code)/assign",
            method: .post,
            assertHasAccessToken: true
        )
    }
}

public typealias PhysicalQRReassignRequestContract = Request<PhysicalQRReassignRequest, PhysicalQRMutationResponse>
extension PhysicalQRReassignRequestContract {

    /// The route the server registers: `POST /api/admin/physicalQR/codes/:code/reassign`.
    public static var physicalQRReassignRoute: Self {
        .init(
            path: "api/admin/physicalQR/codes/:\(PhysicalQRRouteParameter.code)/reassign",
            method: .post,
            assertHasAccessToken: true
        )
    }

    /// Moves an assigned code to a different venue.
    public static func physicalQRReassign(code: String) -> Self {
        .init(
            path: "api/admin/physicalQR/codes/\(code)/reassign",
            method: .post,
            assertHasAccessToken: true
        )
    }
}

public typealias PhysicalQRUnassignRequest = Request<PhysicalQRReasonRequest, PhysicalQRMutationResponse>
extension PhysicalQRUnassignRequest {

    /// The route the server registers: `POST /api/admin/physicalQR/codes/:code/unassign`.
    public static var physicalQRUnassignRoute: Self {
        .init(
            path: "api/admin/physicalQR/codes/:\(PhysicalQRRouteParameter.code)/unassign",
            method: .post,
            assertHasAccessToken: true
        )
    }

    /// Clears a code's venue assignment.
    public static func physicalQRUnassign(code: String) -> Self {
        .init(
            path: "api/admin/physicalQR/codes/\(code)/unassign",
            method: .post,
            assertHasAccessToken: true
        )
    }
}

public typealias PhysicalQRRevokeRequest = Request<PhysicalQRReasonRequest, PhysicalQRMutationResponse>
extension PhysicalQRRevokeRequest {

    /// The route the server registers: `POST /api/admin/physicalQR/codes/:code/revoke`.
    public static var physicalQRRevokeRoute: Self {
        .init(
            path: "api/admin/physicalQR/codes/:\(PhysicalQRRouteParameter.code)/revoke",
            method: .post,
            assertHasAccessToken: true
        )
    }

    /// Revokes a physical code so it can no longer resolve to a venue.
    public static func physicalQRRevoke(code: String) -> Self {
        .init(
            path: "api/admin/physicalQR/codes/\(code)/revoke",
            method: .post,
            assertHasAccessToken: true
        )
    }
}
