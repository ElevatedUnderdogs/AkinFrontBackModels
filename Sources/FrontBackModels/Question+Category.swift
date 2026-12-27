//
//  Question.swift
//  akin
//
//  Created by apple on 5/13/19.
//  Copyright © 2019 ElevatedUnderdogs. All rights reserved.
//

import Foundation

extension Question {
    public enum Category: String, CaseIterable, Codable {
        // Consider removing created because these statuses aren't mulually exclusive,
        // for example there can be questions created by this user in the not answered,
        // answered and all.  This category though is mostly used for making requests to the
        // server and secondarily to for the client presentation.
        case not_answered  // swiftlint:disable:this identifier_name
        case answered
        case all
        case created
    }
}
