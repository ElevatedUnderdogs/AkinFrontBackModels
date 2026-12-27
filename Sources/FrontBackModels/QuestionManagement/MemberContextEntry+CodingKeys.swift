//
//  ContextCatalog.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP31 items 2.1 and 2.7. The global context catalog, and a member's own derived list.
//

import Foundation

extension MemberContextEntry {
    public enum CodingKeys: String, CodingKey {
        case id
        case displayName
        case normalisedKey
        case memberCount
        case yourAnsweredQuestionCount
        case isParticipating
        case isMemberCreated
        case answeredQuestionCount
    }
}
