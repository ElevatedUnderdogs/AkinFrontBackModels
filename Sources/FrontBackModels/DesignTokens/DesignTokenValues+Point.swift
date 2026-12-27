//
//  DesignTokenValueTypes.swift
//  AkinFrontBackModels
//
//  The plain value types DesignTokenValues.swift is written in. They carry no platform colour or
//  font type, so the package still builds for Linux and for the Android contracts bridge; each
//  client converts them into its own colours and fonts.
//

extension DesignTokenValues {

    /// One semantic colour in every appearance, as upper-case `"#RRGGBB"` hex strings.
    public struct ThemedColor: Codable, Equatable, Hashable, Sendable {
        public let light: String
        public let dark: String
        /// The light value with Increase Contrast on, when it differs from `light`.
        public let lightHighContrast: String?
        /// The dark value with Increase Contrast on, when it differs from `dark`.
        public let darkHighContrast: String?

        public init(
            light: String,
            dark: String,
            lightHighContrast: String? = nil,
            darkHighContrast: String? = nil
        ) {
            self.light = light
            self.dark = dark
            self.lightHighContrast = lightHighContrast
            self.darkHighContrast = darkHighContrast
        }

        /// The hex to draw for an appearance. A colour that names no high-contrast value keeps its
        /// normal one with Increase Contrast on, so every platform falls back the same way.
        public func hex(dark isDark: Bool, highContrast: Bool) -> String {
            if highContrast {
                return (isDark ? darkHighContrast : lightHighContrast) ?? (isDark ? dark : light)
            }
            return isDark ? dark : light
        }
    }

    /// A point in a shape's unit square: (0, 0) is the top-left corner, (1, 1) the bottom-right.
    /// `horizontal` is a unit point's x and `vertical` its y.
    public struct Point: Codable, Equatable, Hashable, Sendable {
        public let horizontal: Double
        public let vertical: Double

        public init(horizontal: Double, vertical: Double) {
            self.horizontal = horizontal
            self.vertical = vertical
        }
    }

    /// The two cuts the brand family ships: Avalon 400 and Avalon Bold 700.
    public enum Weight: String, Codable, CaseIterable, Sendable {
        case regular
        case bold
    }
}
