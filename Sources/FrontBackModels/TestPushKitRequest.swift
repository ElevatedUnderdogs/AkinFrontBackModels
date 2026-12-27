//
//  TestPushRoutes.swift
//  AkinFrontBackModels
//
//  Moved from the server's ApiController so the app and the server share them.
//

import Foundation
import StrongContractClient
public typealias TestPushKitRequest = Request<TestPushPayload<String>, StandardPostResponse>
extension TestPushKitRequest {
    /// Sends a VoIP push to the caller's device.
    public static var testPushKitRequest: Self {
        .init(method: .post)
    }
}
