//
//  PhysicalQRRoutes.swift
//  AkinFrontBackModels
//
//  Strong contracts for the physical QR HTTP surface. Every argument travels
//  in the payload. The path is the static var's name.
//

import Foundation
import StrongContractClient
public typealias PhysicalQRNearbyVenuesRequest = Request<PhysicalQRNearbyVenuesPayload, PhysicalQRNearbyVenuesResponse>
extension PhysicalQRNearbyVenuesRequest {

    /// Venues near the admin. POST because the location and filters travel in the body.
    public static var physicalQRNearbyVenues: Self {
        .init(method: .post)
    }
}
