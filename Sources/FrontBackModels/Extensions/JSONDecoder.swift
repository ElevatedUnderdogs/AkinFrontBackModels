//
//  JSONDecoder.swift
//  AkinFrontBackModels
//
//  Shared JSONDecoder configurations. Physical QR JSON uses default camelCase
//  keys and ISO-8601 dates, matching the property names rather than the
//  snake_case conversion the rest of the shared models use.
//

import Foundation

public extension JSONDecoder {

    /// ISO-8601 dates and default keys.
    static var iso8601: JSONDecoder {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        decoder.keyDecodingStrategy = .useDefaultKeys
        return decoder
    }
}
