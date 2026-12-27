//
//  ReviewedFeatureRequests.swift
//  AkinFrontBackModels
//
//  The contracts for the four reviewed features: the unbounded context list,
//  subscriptions, questionnaire toggles, and want to meet.
//
//  WHY THIS FILE EXISTS. GOAL_LOOP31 first shipped these endpoints as
//  stringly typed Vapor routes, `routes.get("api", "user", ":id", "contexts",
//  "catalog")`, with the client holding a hand written copy of each path. That
//  compiles on both sides and 404s in front of a member the first time a path
//  is reworded, because nothing connects the two spellings. Here there is one
//  spelling per endpoint and it is a Swift identifier: the path IS the static
//  property's own name, taken from `#function`, so renaming it moves client and
//  server together or neither compiles.
//
//  The caller is NOT a path parameter. Every one of these is authenticated, and
//  the server reads the member from the verified token with
//  `try await request.verifiedUser()`, the same way `Handler.myReservations`
//  does. A member id in the path was a second source of truth for who is
//  asking, and the old routes had to defend it with `requireCaller`.
//

import Foundation
import StrongContractClient

// MARK: - Contexts

/// Every context in the catalog, ordered by popularity.
public typealias ContextCatalogRequest = Request<Empty, [ContextCatalogEntry]>

extension ContextCatalogRequest {

    /// Every context in the catalog, most populated first, deduplicated on the
    /// folded key. The path is this property's own name.
    public static var contextCatalog: Self {
        .init(method: .post)
    }
}
