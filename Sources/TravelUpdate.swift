//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 10/1/25.
//

import Foundation
// MARK: Server → Client

public enum TravelUpdate: Codable, Equatable {

    case percentTravelled(Double)     // 0.0 ... 1.0
    case exceededRange
}
