//
//  PhysicalQRRoutes.swift
//  AkinFrontBackModels
//
//  Strong contracts for the physical QR HTTP surface. Every argument travels
//  in the payload. The path is the static var's name.
//

import Foundation
import StrongContractClient
public typealias PhysicalQRAdminMeRequest = Request<Empty, PhysicalQRAdminMeResponse>
extension PhysicalQRAdminMeRequest {

    /// Whether the signed-in account is a physical QR admin.
    public static var physicalQRAdminMe: Self {
        .init(method: .get)
    }
}
