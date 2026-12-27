//
//  Location.swift
//
//
//  Created by lsd on 10/05/24.
//

import Foundation

public enum NotificationAuthorizationStatus: Int, Codable {
    case notDetermined = 0, denied, authorized, provisional, ephemeral
}
