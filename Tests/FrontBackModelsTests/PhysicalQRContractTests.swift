//
//  PhysicalQRContractTests.swift
//  FrontBackModelsTests
//
//  Path formatting and Codable round trips for the shared Physical QR contracts.
//

import XCTest
import StrongContractClient
@testable import AkinFrontBackModels

final class PhysicalQRContractTests: XCTestCase {

    private let venueID = UUID(uuidString: "11111111-1111-1111-1111-111111111111")!
    private let advertInstanceID = UUID(uuidString: "22222222-2222-2222-2222-222222222222")!
    private let assignedAt = Date(timeIntervalSince1970: 1_735_689_600) // 2025-01-01T00:00:00Z

    // MARK: - Paths

    func testPhysicalQRResolvePathFillsTheCode() {
        let request = PhysicalQRResolveRequest.physicalQRResolve(code: "29MRPTFX")
        XCTAssertEqual(request.path, "api/physicalQR/29MRPTFX/resolve")
        XCTAssertEqual(request.method, .get)
        XCTAssertFalse(request.assertHasAccessToken)
        XCTAssertFalse(request.path.contains("?"))
        XCTAssertEqual(
            PhysicalQRResolveRequest.physicalQRResolveRoute.path,
            "api/physicalQR/:\(PhysicalQRRouteParameter.code)/resolve"
        )
    }

    func testAdminStaticPathsMatchTheServerRoutes() {
        XCTAssertEqual(PhysicalQRAdminMeRequest.physicalQRAdminMe.path, "api/admin/physicalQR/me")
        XCTAssertEqual(PhysicalQRAdminMeRequest.physicalQRAdminMe.method, .get)
        XCTAssertTrue(PhysicalQRAdminMeRequest.physicalQRAdminMe.assertHasAccessToken)

        XCTAssertEqual(
            PhysicalQRUpsertVenueRequest.physicalQRUpsertVenue.path,
            "api/admin/physicalQR/venues/upsert"
        )
        XCTAssertEqual(PhysicalQRUpsertVenueRequest.physicalQRUpsertVenue.method, .post)
        XCTAssertTrue(PhysicalQRUpsertVenueRequest.physicalQRUpsertVenue.assertHasAccessToken)
    }

    func testVenueAndCodePathsFillTheirParameters() {
        let codes = PhysicalQRVenueCodesRequest.physicalQRVenueCodes(venueID: venueID)
        XCTAssertEqual(
            codes.path,
            "api/admin/physicalQR/venues/\(venueID.uuidString)/codes"
        )
        XCTAssertEqual(codes.method, .get)
        XCTAssertTrue(codes.assertHasAccessToken)
        XCTAssertEqual(
            PhysicalQRVenueCodesRequest.physicalQRVenueCodesRoute.path,
            "api/admin/physicalQR/venues/:\(PhysicalQRRouteParameter.venueID)/codes"
        )

        let assign = PhysicalQRAssignRequestContract.physicalQRAssign(code: "29MRPTFX")
        XCTAssertEqual(assign.path, "api/admin/physicalQR/codes/29MRPTFX/assign")
        XCTAssertEqual(assign.method, .post)
        XCTAssertTrue(assign.assertHasAccessToken)

        let reassign = PhysicalQRReassignRequestContract.physicalQRReassign(code: "29MRPTFX")
        XCTAssertEqual(reassign.path, "api/admin/physicalQR/codes/29MRPTFX/reassign")
        XCTAssertEqual(reassign.method, .post)

        let unassign = PhysicalQRUnassignRequest.physicalQRUnassign(code: "29MRPTFX")
        XCTAssertEqual(unassign.path, "api/admin/physicalQR/codes/29MRPTFX/unassign")
        XCTAssertEqual(unassign.method, .post)

        let revoke = PhysicalQRRevokeRequest.physicalQRRevoke(code: "29MRPTFX")
        XCTAssertEqual(revoke.path, "api/admin/physicalQR/codes/29MRPTFX/revoke")
        XCTAssertEqual(revoke.method, .post)
        XCTAssertTrue(revoke.assertHasAccessToken)
    }

    func testNearbyVenuesPutsQueryItemsOnComponentsRatherThanThePath() {
        let request = PhysicalQRNearbyVenuesRequest.physicalQRNearbyVenues(
            latitude: 37.7749,
            longitude: -122.4194,
            query: "cafe",
            radiusMeters: 250,
            limit: 10
        )
        XCTAssertEqual(request.path, "api/admin/physicalQR/venues/nearby")
        XCTAssertFalse(request.path.contains("?"), "query belongs on components, not in the path")
        XCTAssertEqual(request.method, .get)
        XCTAssertTrue(request.assertHasAccessToken)

        let items = Dictionary(
            uniqueKeysWithValues: (request.baseComponents.queryItems ?? []).map { ($0.name, $0.value) }
        )
        XCTAssertEqual(items[PhysicalQRNearbyVenuesQuery.latitude], "37.7749")
        XCTAssertEqual(items[PhysicalQRNearbyVenuesQuery.longitude], "-122.4194")
        XCTAssertEqual(items[PhysicalQRNearbyVenuesQuery.query], "cafe")
        XCTAssertEqual(items[PhysicalQRNearbyVenuesQuery.radiusMeters], "250.0")
        XCTAssertEqual(items[PhysicalQRNearbyVenuesQuery.limit], "10")
    }

    func testNearbyVenuesOmitsOptionalQueryItemsWhenTheyAreNil() {
        let request = PhysicalQRNearbyVenuesRequest.physicalQRNearbyVenues(
            latitude: 1,
            longitude: 2
        )
        let names = Set((request.baseComponents.queryItems ?? []).map(\.name))
        XCTAssertEqual(names, ["lat", "lng"])
        XCTAssertFalse(request.path.contains("?"))
    }

    // MARK: - Codable round trips

    func testResolveResponseRoundTripsCamelCaseKeys() throws {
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

        let encoded = try PhysicalQRJSON.encoder.encode(row)
        let text = String(decoding: encoded, as: UTF8.self)
        XCTAssertTrue(text.contains("\"venueID\""), text)
        XCTAssertTrue(text.contains("\"advertInstanceID\""), text)
        XCTAssertTrue(text.contains("\"assignedAt\":\"2025-01-01T00:00:00Z\""), text)
    }

    func testAssignReassignAndMutationRoundTrip() throws {
        try assertRoundTrip(
            PhysicalQRAssignRequest(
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
                toVenueInternalID: venueID,
                reason: "moved",
                latitude: 37.78,
                longitude: -122.4
            )
        )
        try assertRoundTrip(PhysicalQRReasonRequest(reason: "retired"))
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
                venueInternalID: venueID,
                materialType: nil,
                latitude: nil,
                longitude: nil,
                confirmReassign: nil
            )
        )
        XCTAssertEqual(assignJSON["venueInternalID"] as? String, venueID.uuidString)
        XCTAssertNil(assignJSON["venue_internal_id"])
    }

    // MARK: - Helpers

    private func assertRoundTrip<T: Codable & Equatable>(_ value: T, file: StaticString = #filePath, line: UInt = #line) throws {
        let data = try PhysicalQRJSON.encoder.encode(value)
        let decoded = try PhysicalQRJSON.decoder.decode(T.self, from: data)
        XCTAssertEqual(decoded, value, file: file, line: line)
    }

    private func jsonObject<T: Encodable>(_ value: T) throws -> [String: Any] {
        let data = try PhysicalQRJSON.encoder.encode(value)
        let object = try JSONSerialization.jsonObject(with: data)
        return try XCTUnwrap(object as? [String: Any])
    }
}
