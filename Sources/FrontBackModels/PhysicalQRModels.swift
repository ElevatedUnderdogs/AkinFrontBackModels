//
//  PhysicalQRModels.swift
//  AkinFrontBackModels
//
//  Wire types for the physical QR API shared by akin (iOS + App Clip) and
//  akin-server-side. Physical QR JSON uses default camelCase keys and ISO-8601
//  dates, matching the property names below rather than the snake_case conversion
//  the rest of the shared models use.
//

import Foundation

/// The printed code the App Clip asks the server to resolve.
public struct PhysicalQRResolvePayload: Codable, Sendable, Equatable, Hashable {
    public let code: String

    public init(code: String) {
        self.code = code
    }
}
