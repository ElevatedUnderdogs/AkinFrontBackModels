//
//  JSONEncoder.swift
//  AkinFrontBackModels
//
//  Shared JSONEncoder configurations. Physical QR JSON uses default camelCase
//  keys and ISO-8601 dates, matching the property names rather than the
//  snake_case conversion the rest of the shared models use.
//

import Foundation

public extension JSONEncoder {

    /// ISO-8601 dates, default keys, sorted keys, and unescaped slashes.
    static var iso8601SortedWithoutSlashes: JSONEncoder {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        encoder.keyEncodingStrategy = .useDefaultKeys
        encoder.outputFormatting = [.sortedKeys, .withoutEscapingSlashes]
        return encoder
    }
}
