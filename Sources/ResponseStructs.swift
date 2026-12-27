//
//  File.swift
//  
//
//  Created by Scott Lydon on 4/7/24.
//

import Foundation

public enum GreetedClientStatus: Codable, CaseIterable, Equatable, Hashable {
    /// After both users confirmed that they met at the meeting point.
    case confirmedMet
    /// When the user started or is moving towards the meeting point
    /// When a user when too far out of range of the meeting location.
    case exceededRange
    /// When the user rejects the other user for a greeting opportunity.
    case rejectedOther
    /// When the user opens the greet and views it.
    case onGoing
    // The other rejected or did something to end the greet.
    case connectionLost
}
