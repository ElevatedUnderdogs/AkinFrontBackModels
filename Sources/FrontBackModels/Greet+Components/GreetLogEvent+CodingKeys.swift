//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 1/31/26.
//

import Foundation

extension GreetLogEvent {
    /// Why do we need explicit coding keys when they match what would be synthesized?
    /// In order to give them CaseIterable conformance for schema generators to list every case.
    /// Schema generator: https://github.com/ElevatedUnderdogs/DecodableSchema
    enum CodingKeys: String, CodingKey, CaseIterable {
        case greetAction, pushQueued, pushSent, pushProviderAccepted, pushFailed, webSocketSent,
            webSocketFailed, deliveryConfirmed, fallbackTriggered, rateLimited, pushNotifReceived,
            voipReceived, rejectedViaAnotherCall, userViewed, greetCreated, greetExpired,
            settingsUpdated, serverFound, clientFound
    }
}
