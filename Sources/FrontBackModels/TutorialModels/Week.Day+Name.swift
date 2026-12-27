//
//  Week.Day.swift
//  akin
//
//  Created by Scott Lydon on 4/2/24.
//  Copyright © 2024 ElevatedUnderdogs. All rights reserved.
//

import Foundation

extension Week.Day {
        public enum Name: String, Codable, CaseIterable {
            case Sunday  // swiftlint:disable:this identifier_name
            case Monday  // swiftlint:disable:this identifier_name
            case Tuesday  // swiftlint:disable:this identifier_name
            case Wednesday  // swiftlint:disable:this identifier_name
            case Thursday  // swiftlint:disable:this identifier_name
            case Friday  // swiftlint:disable:this identifier_name
            case Saturday  // swiftlint:disable:this identifier_name
        }
}
