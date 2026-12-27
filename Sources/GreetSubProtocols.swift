//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 10/1/25.
//

import Foundation

// MARK: Client → Server

public struct TravelDistance: Codable, Equatable {
    public let update: TravelUpdate          // meters to venue at `date`
    public let date: Date             // when measured on device
    public let greetID: UUID

    public init(update: TravelUpdate, date: Date, greetID: UUID) {
        self.update = update
        self.date = date
        self.greetID = greetID
    }
}
