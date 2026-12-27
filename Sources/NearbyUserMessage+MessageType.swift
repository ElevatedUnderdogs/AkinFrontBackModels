//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 5/27/25.
//

import Foundation

extension NearbyUserMessage {

    public enum MessageType: String, Codable, CaseIterable {
        case addUser
        case removeUser
        case updateUser
        case resetAll
    }
}
