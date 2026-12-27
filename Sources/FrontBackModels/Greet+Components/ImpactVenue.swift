//
//  File.swift
//  
//
//  Created by Scott Lydon on 6/22/24.
//

import Foundation

public struct ImpactVenue: Identifiable, Hashable, Codable, Equatable {

    /// Venue id.
    public let id: UUID

    /// Venue name.
    public let name: String

    /// venue address.
    public let address: String

    public init(id: UUID, name: String, address: String) {
        self.id = id
        self.name = name
        self.address = address
    }
}
