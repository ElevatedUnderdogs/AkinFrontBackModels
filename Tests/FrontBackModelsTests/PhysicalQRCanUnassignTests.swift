//
//  PhysicalQRCanUnassignTests.swift
//  AkinFrontBackModels
//

@testable import AkinFrontBackModels
import XCTest

/// The per-code `canUnassign` flag, including bodies from servers that predate it.
final class PhysicalQRCanUnassignTests: XCTestCase {

    private let decoder = JSONDecoder()

    func testVenueCodeRowReadsCanUnassign() throws {
        let json = #"{"code":"7K3M9PQX","status":"active","materialType":"other","scanCount":2,"#
            + #""canMove":true,"canUnassign":true}"#
        let row = try decoder.decode(PhysicalQRVenueCodeRow.self, from: Data(json.utf8))
        XCTAssertEqual(row.canUnassign, true)
    }

    func testVenueCodeRowWithoutCanUnassignDecodesItAsNil() throws {
        let json = #"{"code":"7K3M9PQX","status":"active","materialType":"other","scanCount":2,"canMove":true}"#
        let row = try decoder.decode(PhysicalQRVenueCodeRow.self, from: Data(json.utf8))
        XCTAssertNil(row.canUnassign)
        XCTAssertEqual(row.canMove, true)
    }

    func testResolveReadsCanUnassignFalse() throws {
        let json = #"{"code":"7K3M9PQX","status":"active","canMove":false,"canUnassign":false}"#
        let resolved = try decoder.decode(PhysicalQRResolveResponse.self, from: Data(json.utf8))
        XCTAssertEqual(resolved.canUnassign, false)
    }

    func testResolveWithoutCanUnassignDecodesItAsNil() throws {
        let json = #"{"code":"7K3M9PQX","status":"active"}"#
        let resolved = try decoder.decode(PhysicalQRResolveResponse.self, from: Data(json.utf8))
        XCTAssertNil(resolved.canUnassign)
    }
}
