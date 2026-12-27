//
//  File.swift
//  AkinFrontBackModels
//
//  Created by Scott Lydon on 3/6/25.
//

import Foundation

/// An enum representing base language codes from Locale.availableIdentifiers, based on common Apple-supported languages.
/// Note: The total number of unique base languages in Locale.availableIdentifiers may exceed this list and varies by OS version.
/// This enum includes 40 languages as a representative sample as of March 06, 2025.
public enum LanguageCodeEnum: RawRepresentable, Codable, CaseIterable, Equatable, Hashable {

    /// Represents a supported language code from the predefined set.
    case supported(SupportedLanguageCode)
    /// Represents an unsupported language code, allowing flexibility for other valid codes.
    case unsupported(String)

    /// Initializes a LanguageCode from a raw string value.
    /// - Parameter rawValue: A string representing a language code (e.g., "en", "fr").
    /// - Returns: A LanguageCode instance if the rawValue matches a supported code, or an unsupported case; nil if invalid.
    public init?(rawValue: String) {
        let trimmedValue = rawValue.lowercased()
        if let supported = SupportedLanguageCode(rawValue: trimmedValue) {
            self = .supported(supported)
        } else if !trimmedValue.isEmpty {
            self = .unsupported(trimmedValue)
        } else {
            return nil
        }
    }


    /// A static collection of all supported language cases.
    public static var allCases: [LanguageCodeEnum] {
        SupportedLanguageCode.allCases.map { LanguageCodeEnum.supported($0) }
    }

    /// Returns the raw string value of the language code.
    public var rawValue: String {
        switch self {
        case .supported(let supported):
            return supported.rawValue
        case .unsupported(let code):
            return code
        }
    }

    public init(supportedLanguage: SupportedLanguageCode) {
        self = .supported(supportedLanguage)
    }

    /// Initializes a LanguageCode from a string literal.
    /// - Parameter value: A string literal representing a language code (e.g., "en", "fr").
    public init(stringLiteral value: String) {
        self = LanguageCodeEnum(rawValue: value) ?? .unsupported(value)
    }

    /// Returns the localized name of the language based on the current locale.
    public var localizedName: String {
        Locale.current.localizedString(forLanguageCode: rawValue) ?? rawValue
    }
}
