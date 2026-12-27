//
//  Location.swift
//
//
//  Created by lsd on 10/05/24.
//

import Foundation

public enum LocationAuthorizationStatus: Int32, Codable {
    case notDetermined = 0, restricted, denied, authorizedAlways, authorizedWhenInUse
}
