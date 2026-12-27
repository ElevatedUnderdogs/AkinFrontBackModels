//
//  PhysicalQRRoutes.swift
//  AkinFrontBackModels
//
//  Strong contracts for the physical QR HTTP surface. Every argument travels
//  in the payload. The path is the static var's name.
//

import Foundation
import StrongContractClient
public typealias PhysicalQRVenueCodesRequest = Request<PhysicalQRVenueCodesPayload, PhysicalQRVenueCodesResponse>
extension PhysicalQRVenueCodesRequest {

    /// Codes currently assigned to one venue. POST because the venue id travels in the body.
    public static var physicalQRVenueCodes: Self {
        .init(method: .post)
    }
}
