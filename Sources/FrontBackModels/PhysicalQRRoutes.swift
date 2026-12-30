//
//  PhysicalQRRoutes.swift
//  AkinFrontBackModels
//
//  Strong contracts for the physical QR HTTP surface. Every argument travels
//  in the payload. The path is the static var's name.
//

import Foundation
import StrongContractClient

public typealias PhysicalQRResolveRequest = Request<PhysicalQRResolvePayload, PhysicalQRResolveResponse>
extension PhysicalQRResolveRequest {

    /// Resolves one printed physical code. Unauthenticated: the App Clip has no account.
    /// POST because the code travels in the body.
    public static var physicalQRResolve: Self {
        .init(method: .post, assertHasAccessToken: false)
    }
}

public typealias PhysicalQRAdminMeRequest = Request<Empty, PhysicalQRAdminMeResponse>
extension PhysicalQRAdminMeRequest {

    /// Whether the signed-in account is a physical QR admin.
    public static var physicalQRAdminMe: Self {
        .init(method: .get)
    }
}

public typealias PhysicalQRNearbyVenuesRequest = Request<PhysicalQRNearbyVenuesPayload, PhysicalQRNearbyVenuesResponse>
extension PhysicalQRNearbyVenuesRequest {

    /// Venues near the admin. POST because the location and filters travel in the body.
    public static var physicalQRNearbyVenues: Self {
        .init(method: .post)
    }
}

public typealias PhysicalQRUpsertVenueRequest = Request<PhysicalQRVenueUpsertRequest, PhysicalQRVenueUpsertResponse>
extension PhysicalQRUpsertVenueRequest {

    /// Creates or updates a venue the admin is standing at.
    public static var physicalQRUpsertVenue: Self {
        .init(method: .post)
    }
}

public typealias PhysicalQRVenueCodesRequest = Request<PhysicalQRVenueCodesPayload, PhysicalQRVenueCodesResponse>
extension PhysicalQRVenueCodesRequest {

    /// Codes currently assigned to one venue. POST because the venue id travels in the body.
    public static var physicalQRVenueCodes: Self {
        .init(method: .post)
    }
}

public typealias PhysicalQRAssignRequestContract = Request<PhysicalQRAssignRequest, PhysicalQRAssignResponse>
extension PhysicalQRAssignRequestContract {

    /// Assigns one physical code to a venue.
    public static var physicalQRAssign: Self {
        .init(method: .post)
    }
}

public typealias PhysicalQRReassignRequestContract = Request<PhysicalQRReassignRequest, PhysicalQRMutationResponse>
extension PhysicalQRReassignRequestContract {

    /// Moves an assigned code to a different venue.
    public static var physicalQRReassign: Self {
        .init(method: .post)
    }
}

public typealias PhysicalQRUnassignRequestContract = Request<PhysicalQRUnassignRequest, PhysicalQRMutationResponse>
extension PhysicalQRUnassignRequestContract {

    /// Clears a code's venue assignment.
    public static var physicalQRUnassign: Self {
        .init(method: .post)
    }
}

public typealias PhysicalQRRevokeRequestContract = Request<PhysicalQRRevokeRequest, PhysicalQRMutationResponse>
extension PhysicalQRRevokeRequestContract {

    /// Revokes a physical code so it can no longer resolve to a venue.
    public static var physicalQRRevoke: Self {
        .init(method: .post)
    }
}

public typealias PhysicalQRUpdateMaterialRequestContract = Request<
    PhysicalQRUpdateMaterialRequest,
    PhysicalQRMutationResponse
>
extension PhysicalQRUpdateMaterialRequestContract {

    /// Changes a placed code's material without moving it: an admin, or the person who assigned it.
    public static var physicalQRUpdateMaterial: Self {
        .init(method: .post)
    }
}
