//
//  PhysicalQRRound3FieldTests.swift
//  AkinFrontBackModels
//

@testable import AkinFrontBackModels
import XCTest

/// `materialNote` and the per-code `canMove` flag, including bodies from servers that predate them.
final class PhysicalQRRound3FieldTests: XCTestCase {

    private let decoder = JSONDecoder()

    func testVenueCodeRowWithoutNewFieldsDecodesThemAsNil() throws {
        let json = #"{"code":"7K3M9PQX","status":"active","materialType":"other","scanCount":2}"#
        let row = try decoder.decode(PhysicalQRVenueCodeRow.self, from: Data(json.utf8))
        XCTAssertNil(row.materialNote)
        XCTAssertNil(row.canMove)
    }

    func testVenueCodeRowReadsNewFields() throws {
        let json = #"{"code":"7K3M9PQX","status":"active","materialType":"other","scanCount":2,"#
            + #""materialNote":"Mirror cling","canMove":true}"#
        let row = try decoder.decode(PhysicalQRVenueCodeRow.self, from: Data(json.utf8))
        // literal-ok: the wire format fixes this string
        XCTAssertEqual(row.materialNote, "Mirror cling")
        XCTAssertEqual(row.canMove, true)
    }

    func testResolveWithoutNewFieldsDecodesThemAsNil() throws {
        let json = #"{"code":"7K3M9PQX","status":"active","venueName":"The Alley"}"#
        let resolved = try decoder.decode(PhysicalQRResolveResponse.self, from: Data(json.utf8))
        XCTAssertNil(resolved.materialNote)
        XCTAssertNil(resolved.canMove)
        // literal-ok: the wire format fixes this string
        XCTAssertEqual(resolved.venueName, "The Alley")
    }

    func testResolveReadsCanMoveFalse() throws {
        let json = #"{"code":"7K3M9PQX","status":"active","canMove":false,"materialNote":"Mirror cling"}"#
        let resolved = try decoder.decode(PhysicalQRResolveResponse.self, from: Data(json.utf8))
        XCTAssertEqual(resolved.canMove, false)
        // literal-ok: the wire format fixes this string
        XCTAssertEqual(resolved.materialNote, "Mirror cling")
    }

    func testConflictWithoutCanMoveDecodesItAsNil() throws {
        let venue = UUID()
        let json = #"{"error":true,"reason":"taken","existingVenueID":"\#(venue.uuidString)","#
            + #""existingVenueName":"The Alley"}"#
        let conflict = try decoder.decode(PhysicalQRAssignConflictResponse.self, from: Data(json.utf8))
        XCTAssertNil(conflict.canMove)
    }

    func testAssignRequestCarriesMaterialNoteAndOmitsItWhenNil() throws {
        let venue = UUID()
        let withNote = PhysicalQRAssignRequest(
            code: "7K3M9PQX",
            venueInternalID: venue,
            materialType: "other",
            latitude: nil,
            longitude: nil,
            confirmReassign: nil,
            materialNote: "Mirror cling"
        )
        let encoded = try JSONEncoder().encode(withNote)
        let object = try XCTUnwrap(JSONSerialization.jsonObject(with: encoded) as? [String: Any])
        // literal-ok: the wire format fixes this string
        XCTAssertEqual(object["materialNote"] as? String, "Mirror cling")
        XCTAssertEqual(try decoder.decode(PhysicalQRAssignRequest.self, from: encoded), withNote)

        let oldBody = #"{"code":"7K3M9PQX","venueInternalID":"\#(venue.uuidString)","materialType":"coaster"}"#
        let decoded = try decoder.decode(PhysicalQRAssignRequest.self, from: Data(oldBody.utf8))
        XCTAssertNil(decoded.materialNote)
    }

    func testAssignResponseWithoutMaterialNoteDecodesItAsNil() throws {
        let venue = UUID()
        let json = #"{"code":"7K3M9PQX","status":"active","materialType":"other","#
            + #""venueInternalID":"\#(venue.uuidString)","venueGooglePlaceID":"p","venueName":"The Alley","#
            + #""advertInstanceID":"\#(venue.uuidString)","alreadyAssignedToSameVenue":false}"#
        let response = try decoder.decode(PhysicalQRAssignResponse.self, from: Data(json.utf8))
        XCTAssertNil(response.materialNote)
    }
}
