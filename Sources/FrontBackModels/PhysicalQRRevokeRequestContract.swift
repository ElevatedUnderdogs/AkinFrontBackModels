//
//  PhysicalQRRoutes.swift
//  AkinFrontBackModels
//
//  Strong contracts for the physical QR HTTP surface. Every argument travels
//  in the payload. The path is the static var's name.
//

import Foundation
import StrongContractClient
public typealias PhysicalQRRevokeRequestContract = Request<PhysicalQRRevokeRequest, PhysicalQRMutationResponse>
extension PhysicalQRRevokeRequestContract {

    /// Revokes a physical code so it can no longer resolve to a venue.
    public static var physicalQRRevoke: Self {
        .init(method: .post)
    }
}
