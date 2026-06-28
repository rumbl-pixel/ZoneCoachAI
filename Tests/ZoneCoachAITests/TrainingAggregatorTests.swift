import XCTest
@testable import ZoneCoachAIShared

final class TrainingAggregatorTests: XCTestCase {
    func testSummarizeCountsMinutesInZoneUsingSampleDurations() {
        let start = Date(timeIntervalSince1970: 1_800)
        let series = WorkoutHeartRateSeries(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000001")!,
            startedAt: start,
            endedAt: start.addingTimeInterval(1_200),
            samples: [
                HeartRateSample(timestamp: start, beatsPerMinute: 120),
                HeartRateSample(timestamp: start.addingTimeInterval(300), beatsPerMinute: 132),
                HeartRateSample(timestamp: start.addingTimeInterval(900), beatsPerMinute: 150)
            ],
            note: "steady after warmup"
        )

        let summary = TrainingAggregator().summarize(
            series: series,
            zone: HeartRateZone(lowerBound: 128, upperBound: 145)
        )

        XCTAssertEqual(summary.duration, 1_200)
        XCTAssertEqual(summary.averageHeartRate, 134)
        XCTAssertEqual(summary.zone2Minutes, 10)
        XCTAssertEqual(summary.compliance, 0.5, accuracy: 0.001)
        XCTAssertEqual(summary.note, "steady after warmup")
    }

    func testSnapshotIncludesOnlyCurrentWeekWorkouts() {
        let now = Date(timeIntervalSince1970: 1_716_979_200)
        let currentWeekStart = Calendar(identifier: .iso8601).dateInterval(of: .weekOfYear, for: now)!.start
        let inWeek = workout(start: currentWeekStart.addingTimeInterval(3_600), heartRate: 136)
        let previousWeek = workout(start: currentWeekStart.addingTimeInterval(-86_400), heartRate: 136)

        let snapshot = TrainingAggregator().snapshot(
            from: [inWeek, previousWeek],
            zone: HeartRateZone(lowerBound: 128, upperBound: 145),
            weeklyTargetMinutes: 150,
            now: now,
            restingHeartRate: 54,
            hrvMilliseconds: 61,
            vo2Max: 47
        )

        XCTAssertEqual(snapshot.weeklyZone2Minutes, 30)
        XCTAssertEqual(snapshot.weeklyTargetMinutes, 150)
        XCTAssertEqual(snapshot.averageCompliance, 1.0, accuracy: 0.001)
        XCTAssertEqual(snapshot.recentWorkouts.count, 1)
        XCTAssertEqual(snapshot.restingHeartRate, 54)
        XCTAssertEqual(snapshot.hrvMilliseconds, 61)
        XCTAssertEqual(snapshot.vo2Max, 47)
    }

    private func workout(start: Date, heartRate: Int) -> WorkoutHeartRateSeries {
        WorkoutHeartRateSeries(
            startedAt: start,
            endedAt: start.addingTimeInterval(1_800),
            samples: [
                HeartRateSample(timestamp: start, beatsPerMinute: heartRate),
                HeartRateSample(timestamp: start.addingTimeInterval(1_800), beatsPerMinute: heartRate)
            ]
        )
    }
}
