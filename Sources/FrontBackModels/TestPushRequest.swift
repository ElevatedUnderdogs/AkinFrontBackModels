//
//  TestPushRoutes.swift
//  AkinFrontBackModels
//
//  Moved from the server's ApiController so the app and the server share them.
//

import Foundation
import StrongContractClient
public typealias TestPushRequest = Request<TestPushPayload<String>, StandardPostResponse>
extension TestPushRequest {
    /// Sends a regular push to the caller's device.
    public static var testPushRequest: Self {
        .init(method: .post)
    }
}
