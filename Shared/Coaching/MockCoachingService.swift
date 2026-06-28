import Foundation

public struct MockCoachingService: CoachingService {
    public init() {}

    public func recommendation(for snapshot: TrainingSnapshot) async throws -> CoachingRecommendation {
        let remaining = max(0, snapshot.weeklyTargetMinutes - snapshot.weeklyZone2Minutes)
        let compliancePercent = Int((snapshot.averageCompliance * 100).rounded())

        if remaining == 0 {
            return CoachingRecommendation(
                headline: "Aerobic base target complete",
                summary: "You have hit this week's Zone 2 target with \(compliancePercent)% control. Keep the next session easy so the adaptation actually lands.",
                nextWorkout: "Do 25-35 minutes at \(snapshot.zone.lowerBound)-\(snapshot.zone.upperBound) bpm, or take a recovery walk if your legs feel heavy.",
                recoveryNote: "Protect sleep tonight and avoid stacking another hard effort within 24 hours."
            )
        }

        return CoachingRecommendation(
            headline: "Build the base with one controlled session",
            summary: "You are \(snapshot.weeklyZone2Minutes) of \(snapshot.weeklyTargetMinutes) minutes into the weekly aerobic target. Your recent control is \(compliancePercent)%, which is good enough to progress without chasing intensity.",
            nextWorkout: "Aim for \(min(45, max(25, remaining))) minutes at \(snapshot.zone.lowerBound)-\(snapshot.zone.upperBound) bpm. If you drift above range, slow down before pushing through.",
            recoveryNote: "If resting heart rate is elevated or HRV is unusually low, shorten the session and keep it conversational."
        )
    }
}
