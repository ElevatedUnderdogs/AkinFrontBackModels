import XCTest
@testable import AkinFrontBackModels

/// The token values are read by clients on other platforms, so their types have to survive the
/// wire, and every platform has to fall back the same way when a colour has no high-contrast value.
final class DesignTokenModelTests: XCTestCase {

    func testAThemedColourSurvivesTheWireUnchanged() throws {
        let colour = DesignTokenValues.Colors.hairline
        let data = try JSONEncoder().encode(colour)
        XCTAssertEqual(try JSONDecoder().decode(DesignTokenValues.ThemedColor.self, from: data), colour)
    }

    func testIncreaseContrastTakesTheHighContrastValueWhenThereIsOne() throws {
        let colour = DesignTokenValues.Colors.hairline
        XCTAssertEqual(colour.hex(dark: false, highContrast: true), try XCTUnwrap(colour.lightHighContrast))
        XCTAssertEqual(colour.hex(dark: true, highContrast: true), try XCTUnwrap(colour.darkHighContrast))
    }

    func testAColourWithNoHighContrastValueKeepsItsNormalOne() {
        let colour = DesignTokenValues.Colors.surface
        XCTAssertNil(colour.darkHighContrast)
        XCTAssertEqual(colour.hex(dark: true, highContrast: true), colour.dark)
        XCTAssertEqual(colour.hex(dark: false, highContrast: false), colour.light)
    }
}
