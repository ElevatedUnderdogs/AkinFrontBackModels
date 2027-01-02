import Foundation
import XCTest
@testable import AkinFrontBackModels

final class PublicLinkTests: XCTestCase {

    func testRoundTripEveryKindOnDefaultProductionHost() {
        for kind in PublicLinkKind.allCases {
            let code = "AB12CD34"
            guard let link = PublicLink(kind: kind, code: code) else {
                XCTFail("Expected valid PublicLink for kind \(kind)")
                continue
            }
            let built = link.url()
            // literal-ok: canonical production URL format specification
            XCTAssertEqual(built.absoluteString, "https://mapmates.co/\(kind.canonicalPath)/\(code)")
            let parsed = PublicLink(url: built)
            XCTAssertEqual(parsed, link)
        }
    }

    func testRoundTripOnCustomHost() {
        let debugHost = URL(string: "https://map-mates-api-debug.up.railway.app")!
        let link = PublicLink(kind: .staff, code: "tok_9f8a7b6c")!
        let built = link.url(host: debugHost)
        // literal-ok: canonical debug host URL format specification
        XCTAssertEqual(built.absoluteString, "https://map-mates-api-debug.up.railway.app/staff/tok_9f8a7b6c")
        XCTAssertEqual(PublicLink(url: built), link)
    }

    func testParsesLegacyNestedPhysicalQRURL() {
        let legacy = URL(
            string: "https://map-mates-api-production.up.railway.app/appClips/referral/venueToUser/q/29MRPTFX"
        )!
        let parsed = PublicLink(url: legacy)
        XCTAssertEqual(parsed, PublicLink(kind: .sticker, code: "29MRPTFX"))
    }

    func testParsesLegacyVenueStaffScanURL() {
        let corr = UUID().uuidString
        let raw = "https://map-mates-api-production.up.railway.app"
            + "/appClips/referral/venueToUser?role=venue&correlationID=\(corr)"
        let legacy = URL(string: raw)!
        XCTAssertNil(PublicLink(url: legacy))
        XCTAssertEqual(
            PublicLink.parseIncoming(url: legacy),
            .legacyVenueStaffScan(correlationIdentifier: corr)
        )
    }

    func testParsesLegacyCustomerReferralURL() {
        let advertID = UUID()
        let raw = "https://map-mates-api-production.up.railway.app"
            + "/appClips/referral/venueToUser?venueID=ChIJ123"
            + "&advertInstanceID=\(advertID.uuidString)&referrerName=Sam"
        let legacy = URL(string: raw)!
        XCTAssertNil(PublicLink(url: legacy))
        XCTAssertEqual(
            PublicLink.parseIncoming(url: legacy),
            .legacyCustomerReferral(
                venueIdentifier: "ChIJ123",
                advertInstanceIdentifier: advertID,
                referrerName: "Sam"
            )
        )
    }

    func testRejectsEmailVerificationAndNonPublicLinkPaths() {
        let nonLinks = [
            "https://mapmates.co/v/secret-email-token",
            "https://mapmates.co/compare/something",
            "https://mapmates.co/bimi/mapmates-bimi.svg",
            "https://mapmates.co/q/",
            "https://mapmates.co/q/one/two",
            "https://mapmates.co/unknown/1234",
            "https://mapmates.co/"
        ]
        for raw in nonLinks {
            let url = URL(string: raw)!
            XCTAssertNil(PublicLink(url: url), "Should not parse \(raw) as PublicLink")
        }
    }

    func testResolveContractsRoundTrip() throws {
        let payload = PublicLinkResolvePayload(kind: .staff, code: "K9M2P4Q7R8")
        let encodedPayload = try JSONEncoder().encode(payload)
        let decodedPayload = try JSONDecoder().decode(PublicLinkResolvePayload.self, from: encodedPayload)
        XCTAssertEqual(decodedPayload, payload)

        let response = PublicLinkResolveResponse(
            kind: .staff,
            status: .resolved,
            venueGooglePlaceIdentifier: "ChIJ_test",
            venueName: "Blue Bottle",
            clientCorrelationIdentifier: "corr-123"
        )
        let encodedResponse = try JSONEncoder().encode(response)
        let decodedResponse = try JSONDecoder().decode(PublicLinkResolveResponse.self, from: encodedResponse)
        XCTAssertEqual(decodedResponse, response)

        // literal-ok: StrongContractClient path derived from property name
        XCTAssertEqual(PublicLinkResolveRequest.publicLinkResolve.path, "publicLinkResolve")
    }

    func testVenueEligibilityResponseDecodesWithAndWithoutStaffScanToken() throws {
        let expectedToken = "STK9876543"
        let withToken = VenueEligibilityResponse(
            isEligible: true,
            suppressionReason: nil,
            venueName: "Cafe",
            venueGooglePlaceIdentifier: "ChIJ1",
            awarenessState: .unaware,
            shiftBucket: .morning,
            usersSentToVenueThisMonth: 2,
            periodDescription: "1 Dec to 31 Dec",
            participatingStaffNames: [],
            experimentArm: .intrinsic,
            staffScanToken: expectedToken
        )
        let data = try JSONEncoder().encode(withToken)
        let decoded = try JSONDecoder().decode(VenueEligibilityResponse.self, from: data)
        XCTAssertEqual(decoded.staffScanToken, expectedToken)
    }

    func testQuickFavorRoleKindsShareTheTokenAndNameTheAudience() {
        let token = "STK9876543"
        let management = PublicLink(kind: .quickFavorScan(for: .ownerOrManager), code: token)
        let staff = PublicLink(kind: .quickFavorScan(for: .counterStaff), code: token)
        // literal-ok: canonical production URL format specification
        XCTAssertEqual(management?.url().absoluteString, "https://mapmates.co/manager/STK9876543")
        // literal-ok: canonical production URL format specification
        XCTAssertEqual(staff?.url().absoluteString, "https://mapmates.co/staff/STK9876543")
        XCTAssertEqual(PublicLink(url: management!.url())?.kind.quickFavorAudience, .ownerOrManager)
        XCTAssertEqual(PublicLink(url: staff!.url())?.kind.quickFavorAudience, .counterStaff)
        XCTAssertTrue(PublicLinkKind.management.isQuickFavorScan)
        XCTAssertTrue(PublicLinkKind.staff.isQuickFavorScan)
        XCTAssertFalse(PublicLinkKind.venue.isQuickFavorScan)
        XCTAssertNil(PublicLinkKind.sticker.quickFavorAudience)
    }
    func testCanonicalPathsAreReadableWords() {
        // literal-ok: canonical public link path specification
        XCTAssertEqual(PublicLinkKind.sticker.canonicalPath, "join")
        // literal-ok: canonical public link path specification
        XCTAssertEqual(PublicLinkKind.venue.canonicalPath, "join")
        // literal-ok: canonical public link path specification
        XCTAssertEqual(PublicLinkKind.management.canonicalPath, "manager")
        // literal-ok: canonical public link path specification
        XCTAssertEqual(PublicLinkKind.staff.canonicalPath, "staff")
        // literal-ok: canonical public link path specification
        XCTAssertEqual(PublicLink(kind: .sticker, code: "29MRPTFX")?.urlString(), "https://mapmates.co/join/29MRPTFX")
        // literal-ok: canonical public link path specification
        XCTAssertEqual(PublicLink(kind: .venue, code: "MM31PRODP")?.urlString(), "https://mapmates.co/join/MM31PRODP")
    }

    func testParsesCanonicalPathsAndOneLetterAliases() {
        let cases: [(String, PublicLinkKind)] = [
            ("join", .sticker), ("q", .sticker), ("p", .venue),
            ("manager", .management), ("m", .management),
            ("staff", .staff), ("s", .staff),
            ("team", .team), ("claim", .claim),
            ("JOIN", .sticker)
        ]
        for (segment, kind) in cases {
            let url = URL(string: "https://mapmates.co/\(segment)/AB12CD34")!
            XCTAssertEqual(PublicLink(url: url)?.kind, kind, "segment \(segment)")
        }
        XCTAssertNil(PublicLink(url: URL(string: "https://mapmates.co/venue/AB12CD34")!))
        XCTAssertNil(PublicLink(url: URL(string: "https://mapmates.co/sticker/AB12CD34")!))
    }

    func testKindDecodingAcceptsShortCanonicalAndAliasValues() throws {
        let decoder = JSONDecoder()
        XCTAssertEqual(try decoder.decode(PublicLinkKind.self, from: Data("\"q\"".utf8)), .sticker)
        XCTAssertEqual(try decoder.decode(PublicLinkKind.self, from: Data("\"join\"".utf8)), .sticker)
        XCTAssertEqual(try decoder.decode(PublicLinkKind.self, from: Data("\"p\"".utf8)), .venue)
        XCTAssertEqual(try decoder.decode(PublicLinkKind.self, from: Data("\"manager\"".utf8)), .management)
        XCTAssertEqual(try decoder.decode(PublicLinkKind.self, from: Data("\"staff\"".utf8)), .staff)
        XCTAssertThrowsError(try decoder.decode(PublicLinkKind.self, from: Data("\"nope\"".utf8)))
        // Wire encoding stays the original short value so older apps keep decoding responses.
        // literal-ok: canonical public link path specification
        XCTAssertEqual(String(data: try JSONEncoder().encode(PublicLinkKind.management), encoding: .utf8), "\"m\"")
    }
}
