//
//  MemberRoutes.swift
//  AkinFrontBackModels
//
//  Contracts for the member routes the server used to register by string.
//  Every argument travels in the payload. The path is the static var's name.
//

import Foundation
import StrongContractClient

// MARK: - Payloads

/// Names one questionnaire.
public struct QuestionnaireIdPayload: Codable, Hashable, Sendable {
    public let questionnaireId: UUID

    public init(questionnaireId: UUID) {
        self.questionnaireId = questionnaireId
    }
}
