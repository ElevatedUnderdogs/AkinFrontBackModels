//
//  MeetMark.swift
//  AkinFrontBackModels
//
//  GOAL_LOOP31 Part 5, as revised by GOAL_LOOP29 decision D3. Want to meet, private and one
//  sided. There is no reveal, so there is no concealed window either: the window only ever
//  existed to delay a telling that no longer happens.
//

import Foundation

extension MeetMarkedMember {
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case markedAt
        case prompt
        case status
    }
}
