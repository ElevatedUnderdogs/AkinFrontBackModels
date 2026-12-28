import XCTest
@testable import AkinFrontBackModels

/// The free text answer on the venue introduction card: the `other` outcome and the
/// note that comes with it.
final class VenueOtherOutcomeTests: XCTestCase {

    private func encode(_ report: VenueOutcomeReport) throws -> [String: Any] {
        let data = try JSONEncoder().encode(report)
        return try XCTUnwrap(JSONSerialization.jsonObject(with: data) as? [String: Any])
    }

    func testOtherRoundTripsWithItsNote() throws {
        let report = VenueOutcomeReport(
            greetIdentifier: UUID(),
            clientCorrelationIdentifier: "correlation",
            outcome: .other,
            source: .card,
            note: "The manager asked what it costs to join"
        )
        let decoded = try JSONDecoder().decode(
            VenueOutcomeReport.self,
            from: JSONEncoder().encode(report)
        )
        XCTAssertEqual(decoded, report)
        // literal-ok: the wire format fixes this string
        XCTAssertEqual(try encode(report)["outcome"] as? String, "other")
    }

    func testAPayloadFromBeforeTheNoteStillDecodes() throws {
        let json = Data("""
        {"greetIdentifier":"\(UUID().uuidString)","clientCorrelationIdentifier":"c",\
        "outcome":"receptive","source":"card"}
        """.utf8)
        let decoded = try JSONDecoder().decode(VenueOutcomeReport.self, from: json)
        XCTAssertEqual(decoded.outcome, .receptive)
        XCTAssertNil(decoded.note)
    }

    func testAReportWithoutANoteLeavesTheKeyOut() throws {
        let report = VenueOutcomeReport(
            greetIdentifier: UUID(),
            clientCorrelationIdentifier: "c",
            outcome: .noChance,
            source: .ratingScreen
        )
        XCTAssertNil(try encode(report)["note"])
    }

    func testTheNoteIsTrimmedAndCapped() {
        let padded = VenueOutcomeReport(
            greetIdentifier: UUID(),
            clientCorrelationIdentifier: "c",
            outcome: .other,
            source: .card,
            note: "  They said maybe next week \n"
        )
        // literal-ok: the trimmed note is the specification
        XCTAssertEqual(padded.normalizedNote, "They said maybe next week")

        let blank = VenueOutcomeReport(
            greetIdentifier: UUID(),
            clientCorrelationIdentifier: "c",
            outcome: .other,
            source: .card,
            note: "   \n "
        )
        XCTAssertNil(blank.normalizedNote)

        let long = VenueOutcomeReport(
            greetIdentifier: UUID(),
            clientCorrelationIdentifier: "c",
            outcome: .other,
            source: .card,
            note: String(repeating: "a", count: VenueOutcomeReport.noteCharacterLimit + 40)
        )
        XCTAssertEqual(long.normalizedNote?.count, VenueOutcomeReport.noteCharacterLimit)
    }

    func testOtherMovesAwarenessOnlyAsFarAsNoChance() {
        for state in VenueAwarenessState.allCases {
            XCTAssertEqual(
                VenueAwarenessTransition.state(after: .other, from: state),
                VenueAwarenessTransition.state(after: .noChance, from: state)
            )
        }
    }

    func testOtherWaitsTheConservativeFreeze() {
        let shownAt = Date(timeIntervalSince1970: 1_800_000_000)
        let context = VenuePitchContext(
            state: .pitched,
            lastOutcome: .other,
            pitchCountInWindow: 1,
            shiftBucket: .evening,
            lastPitchShiftBucket: .midday,
            lastPitchAt: shownAt,
            lastRefusalAt: nil,
            currentWait: nil,
            now: shownAt.addingTimeInterval(VenueCooldownPolicy.conservativeFreeze - 60)
        )
        guard case .suppressed(let reason) = VenueCooldownPolicy.evaluate(context) else {
            return XCTFail("A note nobody has read yet must not reopen the venue early")
        }
        XCTAssertTrue(reason.contains("in their own words"))
    }
}
