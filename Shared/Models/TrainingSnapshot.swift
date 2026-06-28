import Foundation

public struct TrainingSnapshot: Codable, Equatable, Sendable {
    public let zone: HeartRateZone
    public let weeklyZone2Minutes: Int
    public let weeklyTargetMinutes: Int
    public let averageCompliance: Double
    public let restingHeartRate: Int?
    public let hrvMilliseconds: Double?
    public let vo2Max: Double?
    public let recentWorkouts: [WorkoutSummary]

    public init(
        zone: HeartRateZone,
        weeklyZone2Minutes: Int,
        weeklyTargetMinutes: Int,
        averageCompliance: Double,
        restingHeartRate: Int?,
        hrvMilliseconds: Double?,
        vo2Max: Double?,
        recentWorkouts: [WorkoutSummary]
    ) {
        self.zone = zone
        self.weeklyZone2Minutes = weeklyZone2Minutes
        self.weeklyTargetMinutes = weeklyTargetMinutes
        self.averageCompliance = averageCompliance
        self.restingHeartRate = restingHeartRate
        self.hrvMilliseconds = hrvMilliseconds
        self.vo2Max = vo2Max
        self.recentWorkouts = recentWorkouts
    }
}

public extension TrainingSnapshot {
    static let sample = TrainingSnapshot(
        zone: HeartRateZone(lowerBound: 128, upperBound: 145),
        weeklyZone2Minutes: 89,
        weeklyTargetMinutes: 150,
        averageCompliance: 0.81,
        restingHeartRate: 54,
        hrvMilliseconds: 62,
        vo2Max: 47.2,
        recentWorkouts: WorkoutSummary.samples
    )
}
