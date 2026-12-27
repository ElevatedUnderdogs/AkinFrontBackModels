//
//  TestPushRoutes.swift
//  AkinFrontBackModels
//
//  Moved from the server's ApiController so the app and the server share them.
//

import Foundation
import StrongContractClient

/// A push the caller sends to their own device to check delivery.
public struct TestPushPayload<T: Codable>: Codable {
    public var title: String
    public var body: String
    public var payload: T

    public init(title: String, body: String, payload: T) {
        self.title = title
        self.body = body
        self.payload = payload
    }
}
