//
//  PublicLinkRoutes.swift
//  AkinFrontBackModels
//

import Foundation
import StrongContractClient

public typealias PublicLinkResolveRequest = Request<PublicLinkResolvePayload, PublicLinkResolveResponse>
extension PublicLinkResolveRequest {

    /// Resolves any public link (`mapmates.co/<kind>/<code>`).
    /// Unauthenticated because the App Clip invokes it before sign-in.
    public static var publicLinkResolve: Self {
        .init(method: .post, assertHasAccessToken: false)
    }
}
