//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 1/31/26.
//

import Foundation

/// Delivery channel when the action represents an outbound delivery.
/// Stored as "websocket" | "apple_push" | "voice_push".
public enum GreetActionChannel: String, Codable, CaseIterable {
    case websocket
    case applePush = "apple_push"  /// Apple Push Notification service (APNs)
    case voicePush = "voice_push"  /// Voice-over-Internet push
    case notApplicable = "not_applicable"
}
