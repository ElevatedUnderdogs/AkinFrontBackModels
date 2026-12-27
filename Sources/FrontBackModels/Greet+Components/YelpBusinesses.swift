//
//  YelpBusinesses.swift
//  akin
//
//  Created by Scott Lydon on 3/28/19.
//  Copyright © 2019 ElevatedUnderdogs. All rights reserved.
//

import Foundation

// https://docs.developer.yelp.com/docs/fusion-intro

// MARK: - Yelp
public struct Yelp: Codable {
    public let total: Int
    public let businesses: [Business]
}
