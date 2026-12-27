//
//  TestPushRoutes.swift
//  AkinFrontBackModels
//
//  Moved from the server's ApiController so the app and the server share them.
//

import Foundation
import StrongContractClient
public typealias AdvertiserLoginRequest = Request<AdvertiserLoginPayload, AdvertiserTokenResponse>
extension AdvertiserLoginRequest {
    /// Signs an advertiser in.
    public static var advertiserLogin: Self { .init(method: .post, assertHasAccessToken: false) }
}
