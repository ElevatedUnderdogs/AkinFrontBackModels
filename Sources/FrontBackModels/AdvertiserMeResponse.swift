//
//  TestPushRoutes.swift
//  AkinFrontBackModels
//
//  Moved from the server's ApiController so the app and the server share them.
//

import Foundation
import StrongContractClient
/// Who the advertiser token belongs to.
public struct AdvertiserMeResponse: Codable, Equatable, Sendable {
    public let email: String

    public init(email: String) {
        self.email = email
    }
}
