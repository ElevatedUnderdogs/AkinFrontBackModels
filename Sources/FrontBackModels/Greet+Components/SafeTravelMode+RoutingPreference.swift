//
//  TravelMethod.swift
//  akin
//
//  Created by Scott Lydon on 4/2/24.
//  Copyright © 2024 ElevatedUnderdogs. All rights reserved.
//

import Foundation

extension SafeTravelMode {
    /// Represents the routing preference options, only applicable to DRIVE and TWO_WHEELER.
    public enum RoutingPreference {
        /*
         Computes routes without taking live traffic conditions into consideration.
         Suitable when traffic conditions don't matter or are not applicable. Using
         this value produces the lowest latency. Note: For RouteTravelMode DRIVE and
         TWO_WHEELER, the route and duration chosen are based on road network and
         average time-independent traffic conditions, not current road conditions.
         Consequently, routes may include roads that are temporarily closed. Results
         for a given request may vary over time due to changes in the road network,
         updated average traffic conditions, and the distributed nature of the service.
         Results may also vary between nearly-equivalent routes at any time or frequency.
         **/
        case trafficUnaware
        /*
         Calculates routes taking live traffic conditions into consideration. In
         contrast to TRAFFIC_AWARE_OPTIMAL, some optimizations are applied to
         significantly reduce latency.
         **/
        case trafficAware
        /*
         Calculates the routes taking live traffic conditions into consideration,
         without applying most performance optimizations. Using this value produces
         the highest latency.
         **/
        case trafficAwareOptimal

        /// Maps to the API's string value.
        public var apiValue: String {
            switch self {
            case .trafficUnaware: return "TRAFFIC_UNAWARE"
            case .trafficAware: return "TRAFFIC_AWARE"
            case .trafficAwareOptimal: return "TRAFFIC_AWARE_OPTIMAL"
            }
        }
    }
}
