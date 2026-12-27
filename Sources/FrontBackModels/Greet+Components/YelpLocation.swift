//
//  YelpBusinesses.swift
//  akin
//
//  Created by Scott Lydon on 3/28/19.
//  Copyright © 2019 ElevatedUnderdogs. All rights reserved.
//

import Foundation
// MARK: - Location
public struct Location: Codable {
    public let city, country, address2, address3: String
    public let state, address1, zipCode: String


    // Computed property to get the display address
    public var displayAddress: String {
        var addressComponents: [String] = []

        if !address1.isEmpty { addressComponents.append(address1) }
        if !address2.isEmpty { addressComponents.append(address2) }
        if !address3.isEmpty { addressComponents.append(address3) }
        if !city.isEmpty { addressComponents.append(city) }
        if !state.isEmpty { addressComponents.append(state) }
        if !zipCode.isEmpty { addressComponents.append(zipCode) }
        if !country.isEmpty { addressComponents.append(country) }

        return addressComponents.joined(separator: ", ")
    }
}
