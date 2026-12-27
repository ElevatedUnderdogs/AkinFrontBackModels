//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 10/1/25.
//

import Foundation

extension TravelUpdate {
    /// Why do we need explicit coding keys when they match what would be synthesized?
    /// In order to give them CaseIterable conformance for schema generators to list every case.
    /// Schema generator: https://github.com/ElevatedUnderdogs/DecodableSchema
    enum CodingKeys: String, CodingKey, CaseIterable {
        case percentTravelled, exceededRange
    }
}
