//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 5/27/25.
//

import Foundation

extension NearbyUserMessage {
    public enum CodingKeys: String, CodingKey {
        case type
        case user
        case userID
        case users
    }
}
