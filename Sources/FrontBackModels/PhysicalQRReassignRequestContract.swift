//
//  PhysicalQRRoutes.swift
//  AkinFrontBackModels
//
//  Strong contracts for the physical QR HTTP surface. Every argument travels
//  in the payload. The path is the static var's name.
//

import Foundation
import StrongContractClient
public typealias PhysicalQRReassignRequestContract = Request<PhysicalQRReassignRequest, PhysicalQRMutationResponse>
extension PhysicalQRReassignRequestContract {

    /// Moves an assigned code to a different venue.
    public static var physicalQRReassign: Self {
        .init(method: .post)
    }
}
