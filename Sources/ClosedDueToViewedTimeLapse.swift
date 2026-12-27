//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 10/1/25.
//

import Foundation
public struct ClosedDueToViewedTimeLapse {
    public let greetID: UUID
    public let date: Date

    public init(greetID: UUID, date: Date) {
        self.greetID = greetID
        self.date = date
    }
}

