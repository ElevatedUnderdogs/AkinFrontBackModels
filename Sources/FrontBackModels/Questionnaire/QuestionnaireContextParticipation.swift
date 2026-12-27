//
//  QuestionnaireRowSummary.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP31 items 4.1, 4.2 and 4.5. What a questionnaire row carries.
//

import Foundation
/// Whether a questionnaire counts towards compatibility in one context.
///
/// `D4`: disabling a questionnaire in a context WITHDRAWS the member's answers from compatibility
/// in that context. The responses stay stored, so re enabling is lossless. `D2` beats it: a
/// context the member switched off takes everything in it with it, whatever a questionnaire's own
/// switch says, because the member can create that contradiction in two taps and the server has to
/// settle it rather than leaving each client to guess.
public struct QuestionnaireContextParticipation: Codable, Hashable, Sendable {

    /// The questionnaire.
    public let questionnaireId: UUID

    /// The context it is being enabled or disabled in.
    public let contextId: UUID

    /// Whether the member has the questionnaire switched on in that context.
    public let isEnabledByMember: Bool

    /// Whether the member participates in the context at all.
    public let isContextParticipating: Bool

    /// Memberwise.
    ///
    /// - Parameters:
    ///   - questionnaireId: the questionnaire.
    ///   - contextId: the context.
    ///   - isEnabledByMember: the questionnaire's own switch.
    ///   - isContextParticipating: the context's switch.
    public init(
        questionnaireId: UUID,
        contextId: UUID,
        isEnabledByMember: Bool,
        isContextParticipating: Bool
    ) {
        self.questionnaireId = questionnaireId
        self.contextId = contextId
        self.isEnabledByMember = isEnabledByMember
        self.isContextParticipating = isContextParticipating
    }

    /// Whether this questionnaire's answers count in this context.
    ///
    /// The conflict `D2` settles, resolved in ONE place so three clients cannot each guess. A
    /// context switched off wins: the member is not in that context at all, so there is nothing
    /// there for a questionnaire to count towards.
    public var countsTowardsCompatibility: Bool {
        isContextParticipating && isEnabledByMember
    }
}
