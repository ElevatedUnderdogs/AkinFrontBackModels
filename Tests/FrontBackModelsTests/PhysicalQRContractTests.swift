//
//  PhysicalQRContractTests.swift
//  FrontBackModelsTests
//
//  Auto-generated paths, Physical QR JSON coders, and Codable round trips.
//

import XCTest
import StrongContractClient
@testable import AkinFrontBackModels

final class PhysicalQRContractTests: XCTestCase {

    private let venueID = UUID(uuidString: "11111111-1111-1111-1111-111111111111")!
    private let advertInstanceID = UUID(uuidString: "22222222-2222-2222-2222-222222222222")!
    private let assignedAt = Date(timeIntervalSince1970: 1_735_689_600) // 2025-01-01T00:00:00Z

    // MARK: - Paths

    func testPhysicalQRPathsMatchTheirPropertyNames() {
        XCTAssertEqual(PhysicalQRResolveRequest.physicalQRResolve.path, "physicalQRResolve")
        XCTAssertEqual(PhysicalQRResolveRequest.physicalQRResolve.method, .post)
        XCTAssertFalse(PhysicalQRResolveRequest.physicalQRResolve.assertHasAccessToken)

        XCTAssertEqual(PhysicalQRAdminMeRequest.physicalQRAdminMe.path, "physicalQRAdminMe")
        XCTAssertEqual(PhysicalQRAdminMeRequest.physicalQRAdminMe.method, .get)
        XCTAssertTrue(PhysicalQRAdminMeRequest.physicalQRAdminMe.assertHasAccessToken)

        XCTAssertEqual(PhysicalQRNearbyVenuesRequest.physicalQRNearbyVenues.path, "physicalQRNearbyVenues")
        XCTAssertEqual(PhysicalQRNearbyVenuesRequest.physicalQRNearbyVenues.method, .post)
        XCTAssertTrue(PhysicalQRNearbyVenuesRequest.physicalQRNearbyVenues.assertHasAccessToken)

        XCTAssertEqual(PhysicalQRUpsertVenueRequest.physicalQRUpsertVenue.path, "physicalQRUpsertVenue")
        XCTAssertEqual(PhysicalQRUpsertVenueRequest.physicalQRUpsertVenue.method, .post)
        XCTAssertTrue(PhysicalQRUpsertVenueRequest.physicalQRUpsertVenue.assertHasAccessToken)

        XCTAssertEqual(PhysicalQRVenueCodesRequest.physicalQRVenueCodes.path, "physicalQRVenueCodes")
        XCTAssertEqual(PhysicalQRVenueCodesRequest.physicalQRVenueCodes.method, .post)
        XCTAssertTrue(PhysicalQRVenueCodesRequest.physicalQRVenueCodes.assertHasAccessToken)

        XCTAssertEqual(PhysicalQRAssignRequestContract.physicalQRAssign.path, "physicalQRAssign")
        XCTAssertEqual(PhysicalQRAssignRequestContract.physicalQRAssign.method, .post)
        XCTAssertTrue(PhysicalQRAssignRequestContract.physicalQRAssign.assertHasAccessToken)

        XCTAssertEqual(PhysicalQRReassignRequestContract.physicalQRReassign.path, "physicalQRReassign")
        XCTAssertEqual(PhysicalQRReassignRequestContract.physicalQRReassign.method, .post)

        XCTAssertEqual(PhysicalQRUnassignRequestContract.physicalQRUnassign.path, "physicalQRUnassign")
        XCTAssertEqual(PhysicalQRUnassignRequestContract.physicalQRUnassign.method, .post)

        XCTAssertEqual(PhysicalQRRevokeRequestContract.physicalQRRevoke.path, "physicalQRRevoke")
        XCTAssertEqual(PhysicalQRRevokeRequestContract.physicalQRRevoke.method, .post)
        XCTAssertTrue(PhysicalQRRevokeRequestContract.physicalQRRevoke.assertHasAccessToken)
    }

    // MARK: - JSONEncoder / JSONDecoder

    func testISO8601SortedWithoutSlashesEncoderAndISO8601Decoder() throws {
        struct Probe: Codable, Equatable {
            let url: String
            let zebra: String
            let assignedAt: Date
        }

        let original = Probe(
            url: "https://example.com/physicalQR/resolve",
            zebra: "last",
            assignedAt: assignedAt
        )
        let encoder = JSONEncoder.iso8601SortedWithoutSlashes
        XCTAssertEqual(encoder.outputFormatting, [.sortedKeys, .withoutEscapingSlashes])

        let decoder = JSONDecoder.iso8601
        let data = try encoder.encode(original)
        let text = String(decoding: data, as: UTF8.self)
        XCTAssertEqual(
            text,
            #"{"assignedAt":"2025-01-01T00:00:00Z","url":"https://example.com/physicalQR/resolve","zebra":"last"}"#
        )
        XCTAssertFalse(text.contains("\\/"), text)
        XCTAssertEqual(try decoder.decode(Probe.self, from: data), original)
    }

    // MARK: - Codable round trips

    func testResolvePayloadAndResponseRoundTripsCamelCaseKeys() throws {
        try assertRoundTrip(PhysicalQRResolvePayload(code: "29MRPTFX"))
        let original = PhysicalQRResolveResponse(
            code: "29MRPTFX",
            status: "active",
            materialType: "sticker",
            venueID: "ChIJ123",
            venueInternalID: venueID.uuidString,
            venueName: "Blue Bottle",
            advertInstanceID: advertInstanceID.uuidString,
            referrerName: "Sam"
        )
        try assertRoundTrip(original)
        let json = try jsonObject(original)
        XCTAssertEqual(json["venueID"] as? String, "ChIJ123")
        XCTAssertEqual(json["venueInternalID"] as? String, venueID.uuidString)
        XCTAssertEqual(json["advertInstanceID"] as? String, advertInstanceID.uuidString)
        XCTAssertNil(json["venue_id"])
        XCTAssertEqual(PhysicalQRResolveResponse.unknown(code: "NOPE").status, "unknown")
        XCTAssertEqual(
            PhysicalQRResolveResponse.inactive(code: "29MRPTFX", status: "minted", materialType: "sticker").status,
            "minted"
        )
    }

    func testAdminMeAndNearbyVenuesRoundTrip() throws {
        try assertRoundTrip(PhysicalQRAdminMeResponse(isAdmin: true, adminID: "admin-1"))
        try assertRoundTrip(
            PhysicalQRNearbyVenuesPayload(
                latitude: 37.7749,
                longitude: -122.4194,
                query: "cafe",
                radiusMeters: 250,
                limit: 10
            )
        )
        try assertRoundTrip(
            PhysicalQRNearbyVenuesPayload(latitude: 1, longitude: 2)
        )
        let nearby = PhysicalQRNearbyVenue(
            id: venueID,
            name: "Blue Bottle",
            address: "66 Mint St",
            latitude: 37.78,
            longitude: -122.4,
            distanceMeters: 42.5,
            googlePlaceID: "ChIJ123",
            awarenessState: "engaged",
            activeCodeCount: 3
        )
        try assertRoundTrip(nearby)
        try assertRoundTrip(PhysicalQRNearbyVenuesResponse(venues: [nearby]))
        let json = try jsonObject(nearby)
        XCTAssertEqual(json["googlePlaceID"] as? String, "ChIJ123")
        XCTAssertNil(json["google_place_id"])
    }

    func testVenueUpsertAndCodesRoundTripIncludingISO8601Dates() throws {
        let venue = PhysicalQRVenuePayload(
            id: venueID,
            name: "Blue Bottle",
            address: "66 Mint St",
            latitude: 37.78,
            longitude: -122.4,
            googlePlaceID: "ChIJ123",
            awarenessState: "aware"
        )
        try assertRoundTrip(
            PhysicalQRVenueUpsertRequest(
                name: venue.name,
                address: venue.address,
                latitude: venue.latitude,
                longitude: venue.longitude,
                googlePlaceID: venue.googlePlaceID
            )
        )
        try assertRoundTrip(PhysicalQRVenueUpsertResponse(venue: venue))
        try assertRoundTrip(PhysicalQRVenueCodesPayload(venueID: venueID))

        let row = PhysicalQRVenueCodeRow(
            code: "29MRPTFX",
            status: "active",
            materialType: "sticker",
            venueID: venueID,
            venueName: "Blue Bottle",
            advertInstanceID: advertInstanceID,
            assignedAt: assignedAt,
            scanCount: 4
        )
        try assertRoundTrip(row)
        try assertRoundTrip(PhysicalQRVenueCodesResponse(codes: [row]))

        let encoded = try JSONEncoder.iso8601SortedWithoutSlashes.encode(row)
        let text = String(decoding: encoded, as: UTF8.self)
        XCTAssertTrue(text.contains("\"venueID\""), text)
        XCTAssertTrue(text.contains("\"advertInstanceID\""), text)
        XCTAssertTrue(text.contains("\"assignedAt\":\"2025-01-01T00:00:00Z\""), text)
    }

    func testAssignReassignAndMutationRoundTrip() throws {
        try assertRoundTrip(
            PhysicalQRAssignRequest(
                code: "29MRPTFX",
                venueInternalID: venueID,
                materialType: "sticker",
                latitude: 37.78,
                longitude: -122.4,
                confirmReassign: true
            )
        )
        try assertRoundTrip(
            PhysicalQRAssignResponse(
                code: "29MRPTFX",
                status: "active",
                materialType: "sticker",
                venueInternalID: venueID,
                venueGooglePlaceID: "ChIJ123",
                venueName: "Blue Bottle",
                advertInstanceID: advertInstanceID,
                alreadyAssignedToSameVenue: false
            )
        )
        let conflict = PhysicalQRAssignConflictResponse(
            error: true,
            reason: "alreadyAssigned",
            existingVenueID: venueID,
            existingVenueName: "Blue Bottle",
            assignedAt: assignedAt
        )
        try assertRoundTrip(conflict)
        let thrown: Error = conflict
        XCTAssertEqual(thrown as? PhysicalQRAssignConflictResponse, conflict)

        try assertRoundTrip(
            PhysicalQRReassignRequest(
                code: "29MRPTFX",
                toVenueInternalID: venueID,
                reason: "moved",
                latitude: 37.78,
                longitude: -122.4
            )
        )
        try assertRoundTrip(PhysicalQRUnassignRequest(code: "29MRPTFX", reason: "retired"))
        try assertRoundTrip(PhysicalQRRevokeRequest(code: "29MRPTFX"))
        try assertRoundTrip(
            PhysicalQRMutationResponse(
                code: "29MRPTFX",
                status: "unassigned",
                materialType: "sticker",
                venueInternalID: nil,
                advertInstanceID: nil
            )
        )

        let assignJSON = try jsonObject(
            PhysicalQRAssignRequest(
                code: "29MRPTFX",
                venueInternalID: venueID,
                materialType: nil,
                latitude: nil,
                longitude: nil,
                confirmReassign: nil
            )
        )
        XCTAssertEqual(assignJSON["code"] as? String, "29MRPTFX")
        XCTAssertEqual(assignJSON["venueInternalID"] as? String, venueID.uuidString)
        XCTAssertNil(assignJSON["venue_internal_id"])
    }

    // MARK: - Helpers

    private func assertRoundTrip<T: Codable & Equatable>(_ value: T, file: StaticString = #filePath, line: UInt = #line) throws {
        let data = try JSONEncoder.iso8601SortedWithoutSlashes.encode(value)
        let decoded = try JSONDecoder.iso8601.decode(T.self, from: data)
        XCTAssertEqual(decoded, value, file: file, line: line)
    }

    private func jsonObject<T: Encodable>(_ value: T) throws -> [String: Any] {
        let data = try JSONEncoder.iso8601SortedWithoutSlashes.encode(value)
        let object = try JSONSerialization.jsonObject(with: data)
        return try XCTUnwrap(object as? [String: Any])
    }
}
