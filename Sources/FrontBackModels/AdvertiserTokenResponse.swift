//
//  TestPushRoutes.swift
//  AkinFrontBackModels
//
//  Moved from the server's ApiController so the app and the server share them.
//

import Foundation
import StrongContractClient
/// The bearer token an advertiser signs in for.
public struct AdvertiserTokenResponse: Codable, Sendable {
    public let token: String

    public init(token: String) {
        self.token = token
    }
}
