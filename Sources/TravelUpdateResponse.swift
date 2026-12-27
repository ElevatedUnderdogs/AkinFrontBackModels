//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 10/1/25.
//

import Foundation
public struct TravelUpdateResponse: Codable, Equatable {
    public let greetID: UUID
    public let value: TravelUpdate

    public init(greetID: UUID, value: TravelUpdate) {
        self.greetID = greetID
        self.value = value
    }
}
