//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 6/24/25.
//

import Foundation

/// Represents the source that triggered the moderation flag.
/// Combines both manual user reports and automatic flagging (e.g. AI, heuristics)
/// This prevents creating two nearly identical moderation models and a combinatorial
/// explosion of join/audit logic.
public enum FlagSource: String, Codable, CaseIterable {
    case appleIntelligence
    case autoServerOpenAI
    case manualOtherUser
}
