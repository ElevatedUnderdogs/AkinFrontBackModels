//
//  LocalNotifications.swift
//  akin
//
//  Created by Scott Lydon on 4/9/19.
//  Copyright © 2019 ElevatedUnderdogs. All rights reserved.
//

import Foundation

extension Greet.Notification.LocalModel {
        public enum Key: String, Codable, CaseIterable {
            case getReviewTime
            case weClosedTheGreet
        }
}
