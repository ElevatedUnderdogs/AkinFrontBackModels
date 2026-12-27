import Foundation

//
//  NewUserBasicInfo.swift
//  akin
//
//  Created by Scott Lydon on 8/5/19.
//  Copyright © 2019 ElevatedUnderdogs. All rights reserved.
//

import Foundation
import EncryptDecryptKey
// MARK: - Data shape you’ll pass back
public struct VenueInfo: Hashable, Equatable, Codable {

    /// Google places id is a `String` not `UUID`.
    public let googlePlacesid: String
    public let name: String
    public let address: String
    public let coordinates: Coordinates
    public let url: String
    public let googlePlacesTypes: [String]

    public init(
        googlePlacesid: String,
        name: String,
        address: String,
        coordinate: Coordinates,
        url: String,
        googlePlacesTypes: [String]
    ) {
        self.googlePlacesid = googlePlacesid
        self.name = name
        self.address = address
        self.coordinates = coordinate
        self.url = url
        self.googlePlacesTypes = googlePlacesTypes
    }

    // Equality by id only (stable identity)
    public static func == (lhs: VenueInfo, rhs: VenueInfo) -> Bool {
        lhs.googlePlacesid == rhs.googlePlacesid
    }

    // Hash by id only
    public func hash(into hasher: inout Hasher) { hasher.combine(googlePlacesid) }
}
