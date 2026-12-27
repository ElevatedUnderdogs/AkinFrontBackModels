//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 1/31/26.
//

import Foundation

// MARK: - DB-backed enums (top-level, no nesting)
public enum GreetActionActorKind: String, Codable, CaseIterable {
    case user
    case server
    case system
}
