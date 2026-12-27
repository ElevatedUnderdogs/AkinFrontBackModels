//
//  NewUserBasicInfo.swift
//  akin
//
//  Created by Scott Lydon on 8/5/19.
//  Copyright © 2019 ElevatedUnderdogs. All rights reserved.
//

import Foundation
import EncryptDecryptKey
public struct ReferralSelection: Hashable, Equatable, Codable {
    public let venue: VenueInfo
    public let personName: String?

    public init(venue: VenueInfo, personName: String?) {
        self.venue = venue
        self.personName = personName
    }
}
