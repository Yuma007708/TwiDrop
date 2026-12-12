import XCTest
@testable import TwiDropKit

final class CrashReportingSettingsTests: XCTestCase {
    func testDebugBuildDoesNotStart() {
        XCTAssertFalse(CrashReportingSettings.shouldStart(isDebugBuild: true, dsn: CrashReportingSettings.dsn))
    }

    func testReleaseBuildStartsWithDSN() {
        XCTAssertTrue(CrashReportingSettings.shouldStart(isDebugBuild: false, dsn: CrashReportingSettings.dsn))
    }

    func testEmptyDSNDoesNotStart() {
        XCTAssertFalse(CrashReportingSettings.shouldStart(isDebugBuild: false, dsn: ""))
    }

    func testDSNIsPublicUSIngestURL() throws {
        let url = try XCTUnwrap(URL(string: CrashReportingSettings.dsn))
        XCTAssertEqual(url.scheme, "https")
        XCTAssertTrue(url.host?.hasSuffix(".ingest.us.sentry.io") == true)
    }

    func testPrivacySettingsAreLockedDown() {
        let s = CrashReportingSettings.standard
        XCTAssertFalse(s.sendDefaultPii)
        XCTAssertFalse(s.attachScreenshot)
        XCTAssertFalse(s.attachViewHierarchy)
        XCTAssertEqual(s.sessionReplaySessionSampleRate, 0)
        XCTAssertEqual(s.sessionReplayOnErrorSampleRate, 0)
        XCTAssertFalse(s.enableNetworkBreadcrumbs)
        XCTAssertFalse(s.enableNetworkTracking)
    }

    func testTracingIsTenPercentAndLogsEnabled() {
        let s = CrashReportingSettings.standard
        XCTAssertEqual(s.tracesSampleRate, 0.1)
        XCTAssertTrue(s.enableLogs)
    }
}
