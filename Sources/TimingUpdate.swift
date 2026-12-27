//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 10/1/25.
//

import Foundation
// MARK: Server → Client (incremental updates)

public enum TimingUpdate: Codable, Equatable {

    case agreed(Int)     // minutes
    case rejected(Int)   // minutes

    public var rawValue: String {
        switch self {
        case .agreed(let minutes):
            return "agreed to \(minutes) minutes"
        case .rejected(let minutes):
            return "rejected \(minutes) minutes"
        }
    }
}
