//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 10/1/25.
//

import Foundation
public struct ViewedResponse {
    /// When the user opened the greet UI (e.g., in viewDidAppear).
    public let date: Date
    /// The greet this view pertains to.
    public let greetID: UUID

    public init(date: Date, greetID: UUID) {
        self.date = date
        self.greetID = greetID
    }
}
