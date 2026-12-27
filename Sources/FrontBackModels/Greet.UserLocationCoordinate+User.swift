//
//  Greet+LocationCoordinate.swift
//  akin
//
//  Created by Jiten Devlani on 02/07/21.
//  Copyright © 2021 ElevatedUnderdogs. All rights reserved.
//

import Foundation

extension Greet.UserLocationCoordinate {
        public struct User: Codable {
            public let id: UUID
//            let accessToken: String
            public init(id: UUID) {
                self.id = id
            }
        }
}
