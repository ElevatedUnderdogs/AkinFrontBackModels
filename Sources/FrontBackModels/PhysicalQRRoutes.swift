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
