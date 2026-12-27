//
//  YelpBusinesses.swift
//  akin
//
//  Created by Scott Lydon on 3/28/19.
//  Copyright © 2019 ElevatedUnderdogs. All rights reserved.
//

import Foundation

extension Location {
    enum CodingKeys: String, CodingKey {
        case city
        case country
        case address2
        case address3
        case state
        case address1
        case zipCode = "zip_code"
    }
}
