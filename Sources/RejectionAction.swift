//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 10/1/25.
//

import Foundation
// MARK: Client → Server

public enum RejectionAction: String, Codable, CaseIterable, Equatable {
    case dismiss   // before agreeing
    case cancel    // after agreeing
    case rejectedVoip  // tapped red close call button.
    case closedApp  // user closed the app
    case rejectedByAcceptingAnotherCall
}
