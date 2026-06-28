import Foundation

public struct TrainingAggregator: Sendable {
    public init() {}

    public func summarize(
        series: WorkoutHeartRateSeries,
        zone: HeartRateZone
    ) -> WorkoutSummary {
        let samples = series.samples.filter {
            $0.timestamp >= series.startedAt && $0.timestamp <= series.endedAt
        }

        guard !samples.isEmpty else {
            return WorkoutSummary(
                id: series.id,
                startedAt: series.startedAt,
                duration: series.duration,
                averageHeartRate: 0,
                zone2Minutes: 0,
                compliance: 0,
                note: series.note
            )
        }

        let averageHeartRate = Int((Double(samples.map(\.beatsPerMinute).reduce(0, +)) / Double(samples.count)).rounded())
        let zoneSeconds = secondsInZone(samples: samples, workoutEnd: series.endedAt, zone: zone)
        let zoneMinutes = Int((zoneSeconds / 60).rounded(.down))
        let compliance = series.duration > 0 ? min(1, max(0, zoneSeconds / series.duration)) : 0

        return WorkoutSummary(
            id: series.id,
            startedAt: series.startedAt,
            duration: series.duration,
            averageHeartRate: averageHeartRate,
            zone2Minutes: zoneMinutes,
            compliance: compliance,
            note: series.note
        )
    }

    public func snapshot(
        from workouts: [WorkoutHeartRateSeries],
        zone: HeartRateZone,
        weeklyTargetMinutes: Int,
        now: Date = .now,
        restingHeartRate: Int?,
        hrvMilliseconds: Double?,
        vo2Max: Double?
    ) -> TrainingSnapshot {
        let weekStart = Calendar(identifier: .iso8601).dateInterval(of: .weekOfYear, for: now)?.start
            ?? now.addingTimeInterval(-7 * 24 * 60 * 60)

        let summaries = workouts
            .filter { $0.startedAt >= weekStart && $0.startedAt <= now }
            .map { summarize(series: $0, zone: zone) }
            .sorted { $0.startedAt > $1.startedAt }

        let weeklyZone2Minutes = summaries.map(\.zone2Minutes).reduce(0, +)
        let averageCompliance = summaries.isEmpty
            ? 0
            : summaries.map(\.compliance).reduce(0, +) / Double(summaries.count)

        return TrainingSnapshot(
            zone: zone,
            weeklyZone2Minutes: weeklyZone2Minutes,
            weeklyTargetMinutes: weeklyTargetMinutes,
            averageCompliance: averageCompliance,
            restingHeartRate: restingHeartRate,
            hrvMilliseconds: hrvMilliseconds,
            vo2Max: vo2Max,
            recentWorkouts: Array(summaries.prefix(5))
        )
    }

    private func secondsInZone(
        samples: [HeartRateSample],
        workoutEnd: Date,
        zone: HeartRateZone
    ) -> TimeInterval {
        guard let firstSample = samples.first else { return 0 }
        var zoneSeconds: TimeInterval = 0

        for index in samples.indices {
            let sample = samples[index]
            let nextTimestamp = samples.index(after: index) < samples.endIndex
                ? samples[samples.index(after: index)].timestamp
                : workoutEnd

            let seconds = max(0, nextTimestamp.timeIntervalSince(sample.timestamp))
            if zone.status(for: sample.beatsPerMinute) == .inZone {
                zoneSeconds += seconds
            }
        }

        if samples.count == 1, zone.status(for: firstSample.beatsPerMinute) == .inZone {
            return max(0, workoutEnd.timeIntervalSince(firstSample.timestamp))
        }

        return zoneSeconds
    }
}
