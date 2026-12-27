//
//  TravelMethod.swift
//  akin
//
//  Created by Scott Lydon on 4/2/24.
//  Copyright © 2024 ElevatedUnderdogs. All rights reserved.
//

import Foundation
/// Represents the travel mode and its optional routing preference for the Google Routes API.
public enum SafeTravelMode {
    /// Driving with an optional routing preference (valid for DRIVE).
    case drive(routingPreference: RoutingPreference?)
    /// Two-wheeler with an optional routing preference (valid for TWO_WHEELER).
    case twoWheeler(routingPreference: RoutingPreference?)
    /// Walking (no routing preference allowed).
    case walk
    /// Bicycle (no routing preference allowed).
    case bicycle
    /// Transit (no routing preference allowed).
    case transit


    /// Maps to the API's travelMode string value.
    public var apiValue: String {
        switch self {
        case .drive: return "DRIVE"
        case .twoWheeler: return "TWO_WHEELER"
        case .walk: return "WALK"
        case .bicycle: return "BICYCLE"
        case .transit: return "TRANSIT"
        }
    }

    /// Extracts the routing preference if it exists.
    public var routingPreference: RoutingPreference? {
        switch self {
        case .drive(let pref), .twoWheeler(let pref):
            return pref
        case .walk, .bicycle, .transit:
            return nil
        }
    }
}
