//
//  PhysicalQRRoutes.swift
//  AkinFrontBackModels
//
//  Strong contracts for the physical QR HTTP surface. Every argument travels
//  in the payload. The path is the static var's name.
//

import Foundation
import StrongContractClient
public typealias PhysicalQRUnassignRequestContract = Request<PhysicalQRUnassignRequest, PhysicalQRMutationResponse>
extension PhysicalQRUnassignRequestContract {

    /// Clears a code's venue assignment.
    public static var physicalQRUnassign: Self {
        .init(method: .post)
    }
}
