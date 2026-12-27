//
//  PhysicalQRRoutes.swift
//  AkinFrontBackModels
//
//  Strong contracts for the physical QR HTTP surface. Every argument travels
//  in the payload. The path is the static var's name.
//

import Foundation
import StrongContractClient
public typealias PhysicalQRUpsertVenueRequest = Request<PhysicalQRVenueUpsertRequest, PhysicalQRVenueUpsertResponse>
extension PhysicalQRUpsertVenueRequest {

    /// Creates or updates a venue the admin is standing at.
    public static var physicalQRUpsertVenue: Self {
        .init(method: .post)
    }
}
