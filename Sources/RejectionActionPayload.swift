//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 10/1/25.
//

import Foundation
/// Can be used as the payload from client > server and as a response from server > other client.
public struct RejectionActionPayload: Codable, Equatable {
    public let greetID: UUID
    public let action: RejectionAction

    public init(greetID: UUID, action: RejectionAction) {
        self.greetID = greetID
        self.action = action
    }
}
