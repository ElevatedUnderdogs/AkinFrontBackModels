//
//  QuestionnaireRowSummary.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP31 items 4.1, 4.2 and 4.5. What a questionnaire row carries.
//

import Foundation

extension QuestionnaireCreator {
    /// Why do we need explicit coding keys when they match what would be synthesized?
    /// In order to give them CaseIterable conformance for schema generators to list every case.
    /// Schema generator: https://github.com/ElevatedUnderdogs/DecodableSchema
    enum CodingKeys: String, CodingKey, CaseIterable {
        case you, member, anonymous
    }
}
