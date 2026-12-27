//
//  AppNotification.swift
//  akin
//
//  Created by Scott Lydon on 4/9/19.
//  Copyright © 2019 ElevatedUnderdogs. All rights reserved.
//

import Foundation

extension Greet.Notification {
        enum CaseType: String, Codable, CaseIterable {
            case getRating
            case greet
            case silentLocationUpdate
        }
}
