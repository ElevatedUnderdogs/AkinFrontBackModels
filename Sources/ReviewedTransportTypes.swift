//
//  ReviewedTransportTypes.swift
//  AkinFrontBackModels
//
//  Payload and response types for the endpoints the iOS client calls.
//
//  WHY THEY MOVED HERE. Each was declared on the server as a Vapor `Content`
//  type, which the client cannot import, so every one of these endpoints was
//  reachable only by building its path and its body by hand on the client. Two
//  definitions of every field lived in two repositories with nothing comparing
//  them. A contract cannot exist until both sides can name the same type.
//
//  `Content` conformance stays on the server, in ReviewedFeatureContent.swift,
//  because it is a Vapor protocol and this package does not depend on Vapor.
//

import Foundation

public struct AuthorVisibilityAudit: Codable, Hashable, Sendable {
    public let questionId: UUID
    public let oldVisibility: AuthorVisibility
    public let newVisibility: AuthorVisibility
    public let actorId: UUID
    public let changedAt: Date

    public init(
        questionId: UUID,
        oldVisibility: AuthorVisibility,
        newVisibility: AuthorVisibility,
        actorId: UUID,
        changedAt: Date
    ) {
        self.questionId = questionId
        self.oldVisibility = oldVisibility
        self.newVisibility = newVisibility
        self.actorId = actorId
        self.changedAt = changedAt
    }
}
