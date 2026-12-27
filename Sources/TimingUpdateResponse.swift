//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 10/1/25.
//

import Foundation
public struct TimingUpdateResponse: Codable, Equatable {
    public let greetID: UUID
    public let value: [TimingUpdate]

    public init(greetID: UUID, value: [TimingUpdate]) {
        self.greetID = greetID
        self.value = value
    }

    var message: String {
        "They \(value.map(\.rawValue).joined(separator: ", "))"
    }
}
