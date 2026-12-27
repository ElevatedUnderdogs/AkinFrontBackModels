//
//  YelpBusinesses.swift
//  akin
//
//  Created by Scott Lydon on 3/28/19.
//  Copyright © 2019 ElevatedUnderdogs. All rights reserved.
//

import Foundation

extension Business {
    enum CodingKeys: String, CodingKey {
        case rating
        case price
        case phone
        case id
        case categories
        case reviewCount = "review_count"
        case name
        case url
        case coordinates
        case imageURL = "image_url"
        case location
    }
}
