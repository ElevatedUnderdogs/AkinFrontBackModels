//
//  Requirement.swift
//  akin
//
//  Created by Scott Lydon on 8/4/19.
//  Copyright © 2019 ElevatedUnderdogs. All rights reserved.
//

extension Requirement {
        /// Why do we need explicit coding keys when they match what would be synthesized?
        /// In order to give them CaseIterable conformance for schema generators to list every case.
        /// Schema generator: https://github.com/ElevatedUnderdogs/DecodableSchema
        enum CodingKeys: String, CodingKey, CaseIterable {
            case birthday, location, profilePic, pushNotification, callKitConsent
        }
}
