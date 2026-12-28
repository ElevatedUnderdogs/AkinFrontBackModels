//
//  PhysicalQRAdminMeCapabilityTests.swift
//  AkinFrontBackModels
//

@testable import AkinFrontBackModels
import XCTest

/// Capability flags on the QR assignment `me` body, including bodies from servers that predate them.
final class PhysicalQRAdminMeCapabilityTests: XCTestCase {

    private let decoder = JSONDecoder()

    func testFlagsMissingFromAnAdminBodyAllowEverything() throws {
        let admin = try decoder.decode(
            PhysicalQRAdminMeResponse.self,
            from: Data(#"{"isAdmin":true,"adminID":"admin-1"}"#.utf8)
        )
        XCTAssertTrue(admin.canAssign)
        XCTAssertTrue(admin.canReassign)
        XCTAssertTrue(admin.canUnassign)
        XCTAssertTrue(admin.canRevoke)
    }

    func testFlagsMissingFromAMemberBodyAllowNothing() throws {
        let member = try decoder.decode(
            PhysicalQRAdminMeResponse.self,
            from: Data(#"{"isAdmin":false,"adminID":""}"#.utf8)
        )
        XCTAssertFalse(member.canAssign)
        XCTAssertFalse(member.canReassign)
        XCTAssertFalse(member.canUnassign)
        XCTAssertFalse(member.canRevoke)
    }

    func testMemberMayOnlyAssignAndSurvivesEncoding() throws {
        let member = PhysicalQRAdminMeResponse.member
        XCTAssertFalse(member.isAdmin)
        XCTAssertTrue(member.canAssign)
        XCTAssertFalse(member.canReassign)
        XCTAssertFalse(member.canUnassign)
        XCTAssertFalse(member.canRevoke)
        let data = try JSONEncoder().encode(member)
        XCTAssertEqual(try decoder.decode(PhysicalQRAdminMeResponse.self, from: data), member)
        let json = try XCTUnwrap(JSONSerialization.jsonObject(with: data) as? [String: Any])
        XCTAssertEqual(json["canAssign"] as? Bool, true)
        XCTAssertEqual(json["canRevoke"] as? Bool, false)
    }

    func testAdminFactoryAllowsEverything() throws {
        let admin = PhysicalQRAdminMeResponse.admin(id: "admin-2")
        XCTAssertEqual(admin.adminID, "admin-2")
        XCTAssertTrue(admin.canAssign && admin.canReassign && admin.canUnassign && admin.canRevoke)
        let data = try JSONEncoder().encode(admin)
        XCTAssertEqual(try decoder.decode(PhysicalQRAdminMeResponse.self, from: data), admin)
    }
}
