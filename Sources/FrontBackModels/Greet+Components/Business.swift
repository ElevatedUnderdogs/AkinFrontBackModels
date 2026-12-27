//
//  YelpBusinesses.swift
//  akin
//
//  Created by Scott Lydon on 3/28/19.
//  Copyright © 2019 ElevatedUnderdogs. All rights reserved.
//

import Foundation
// MARK: - Business
public struct Business: Codable {
    public let rating: Double
    public let price: String
    public let phone: String
    public let id: UUID
    public let categories: [Category]
    public let reviewCount: Int
    public let name: String
    public let url: String
    public let coordinates: Coordinates
    public let imageURL: String
    public let location: Location

    var venue: Venue {
        Venue(
            url: url,
            name: name,
            address: location.displayAddress,
            latitude: coordinates.latitude,
            longitude: coordinates.longitude
        )
    }

}
