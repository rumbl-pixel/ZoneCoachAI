import XCTest
@testable import ZoneCoachAIShared

final class ZoneCalculatorTests: XCTestCase {
    func testZone2RangeUsesHeartRateReserveWhenRestingHeartRateIsAvailable() {
        let calculator = ZoneCalculator()
        let zone = calculator.zone2Range(age: 36, restingHeartRate: 54, measuredMaxHeartRate: 188)

        XCTAssertEqual(zone.lowerBound, 134)
        XCTAssertEqual(zone.upperBound, 148)
    }

    func testZone2RangeFallsBackToPercentOfMaxHeartRate() {
        let calculator = ZoneCalculator()
        let zone = calculator.zone2Range(age: 40, restingHeartRate: nil, measuredMaxHeartRate: nil)

        XCTAssertEqual(zone.lowerBound, 108)
        XCTAssertEqual(zone.upperBound, 126)
    }

    func testZoneStatusClassifiesHeartRateAgainstBounds() {
        let zone = HeartRateZone(lowerBound: 128, upperBound: 145)

        XCTAssertEqual(zone.status(for: 120), .below)
        XCTAssertEqual(zone.status(for: 136), .inZone)
        XCTAssertEqual(zone.status(for: 151), .above)
    }
}
