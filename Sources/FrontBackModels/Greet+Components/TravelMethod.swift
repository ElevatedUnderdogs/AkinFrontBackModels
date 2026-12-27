//
//  TravelMethod.swift
//  akin
//
//  Created by Scott Lydon on 4/2/24.
//  Copyright © 2024 ElevatedUnderdogs. All rights reserved.
//

import Foundation

public enum TravelMethod: String, Codable, CaseIterable {
    case bike
    case car
    case none
    case walk
    case motorcycle
    case transit

    /// The string used for google places api.
    /// https://developers.google.com/maps/documentation/routes/reference/rest/v2/RouteTravelMode
    public var googlePlaces: SafeTravelMode {
        switch self {
        case .bike: return .bicycle
        case .car: return .drive(routingPreference: .trafficAware)
        case .none, .walk: return .walk
        case .motorcycle: return .twoWheeler(routingPreference: .trafficAware)
        case .transit: return .transit
        }
    }

    public var emoji: String {
        switch self {
        case .bike: return "🚲"
        case .car: return "🚗"
        case .none, .walk: return "👣"
        case .motorcycle: return "🏍️"
        case .transit: return "🚇"
        }
    }
}
