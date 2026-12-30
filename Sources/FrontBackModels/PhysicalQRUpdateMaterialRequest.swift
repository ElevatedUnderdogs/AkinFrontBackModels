//
//  PhysicalQRUpdateMaterialRequest.swift
//  AkinFrontBackModels
//

import Foundation

/// Changes the material of a placed code, keeping its venue. Allowed for an admin or the person who
/// assigned the current placement, the same rule as moving it.
public struct PhysicalQRUpdateMaterialRequest: Codable, Sendable, Equatable, Hashable {
    public let code: String
    /// An `AdvertMedium` raw value, as on assign.
    public let materialType: String
    /// The typed description, kept only when `materialType` is `other`.
    public let materialNote: String?

    public init(code: String, materialType: String, materialNote: String? = nil) {
        self.code = code
        self.materialType = materialType
        self.materialNote = materialNote
    }
}
