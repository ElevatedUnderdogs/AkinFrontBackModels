//
//  PhysicalQRRoutes.swift
//  AkinFrontBackModels
//
//  Strong contracts for the physical QR HTTP surface. Every argument travels
//  in the payload. The path is the static var's name.
//

import Foundation
import StrongContractClient
public typealias PhysicalQRAssignRequestContract = Request<PhysicalQRAssignRequest, PhysicalQRAssignResponse>
extension PhysicalQRAssignRequestContract {

    /// Assigns one physical code to a venue.
    public static var physicalQRAssign: Self {
        .init(method: .post)
    }
}
