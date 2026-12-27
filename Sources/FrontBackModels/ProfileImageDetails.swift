//
//  File.swift
//  
//
//  Created by Scott Lydon on 6/24/24.
//

import Foundation

public struct ProfileImageDetails: Codable {
    public let url: String
    public let metaDataID: UUID

    public init(url: String, metaDataID: UUID) {
        self.url = url
        self.metaDataID = metaDataID
    }
}
