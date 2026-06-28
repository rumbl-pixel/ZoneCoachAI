import XCTest
@testable import ZoneCoachAIShared

final class CoachingPromptBuilderTests: XCTestCase {
    func testContextSummaryWarnsWhenComplianceIsLow() {
        let snapshot = TrainingSnapshot(
            zone: HeartRateZone(lowerBound: 128, upperBound: 145),
            weeklyZone2Minutes: 40,
            weeklyTargetMinutes: 150,
            averageCompliance: 0.52,
            restingHeartRate: 55,
            hrvMilliseconds: 60,
            vo2Max: 45,
            recentWorkouts: WorkoutSummary.samples
        )

        let summary = CoachingPromptBuilder().contextSummary(for: snapshot)

        XCTAssertTrue(summary.contains("110 Zone 2 minutes remain"))
        XCTAssertTrue(summary.contains("average control is only 52%"))
        XCTAssertTrue(summary.contains("easier pacing"))
    }

    func testPromptIncludesCoachContextAndHealthMetrics() {
        let prompt = CoachingPromptBuilder().prompt(
            for: TrainingSnapshot.sample,
            userGoal: "Improve endurance for hiking"
        )

        XCTAssertTrue(prompt.contains("Coach context:"))
        XCTAssertTrue(prompt.contains("Improve endurance for hiking"))
        XCTAssertTrue(prompt.contains("target_zone_bpm=128-145"))
        XCTAssertTrue(prompt.contains("vo2_max=47.2"))
    }
}
