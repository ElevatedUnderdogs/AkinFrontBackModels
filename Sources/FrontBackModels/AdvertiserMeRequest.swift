//
//  TestPushRoutes.swift
//  AkinFrontBackModels
//
//  Moved from the server's ApiController so the app and the server share them.
//

import Foundation
import StrongContractClient
public typealias AdvertiserMeRequest = Request<Empty, AdvertiserMeResponse>
extension AdvertiserMeRequest {
    /// The signed-in advertiser.
    public static var advertiserMe: Self { .init(method: .get) }
}
