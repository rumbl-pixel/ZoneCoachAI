import Foundation

public struct CoachingPromptBuilder: Sendable {
    public init() {}

    public func contextSummary(for snapshot: TrainingSnapshot) -> String {
        let remaining = max(0, snapshot.weeklyTargetMinutes - snapshot.weeklyZone2Minutes)
        let compliance = Int((snapshot.averageCompliance * 100).rounded())

        if snapshot.recentWorkouts.isEmpty {
            return "No recent workouts are available. Start with a short Zone 2 baseline session and avoid over-prescribing intensity."
        }

        if remaining == 0 {
            return "Weekly Zone 2 target is complete with \(compliance)% average control. Prioritize recovery or a short maintenance session."
        }

        if snapshot.averageCompliance < 0.65 {
            return "\(remaining) Zone 2 minutes remain this week, but average control is only \(compliance)%. Recommend easier pacing before increasing volume."
        }

        return "\(remaining) Zone 2 minutes remain this week with \(compliance)% average control. Recommend a steady aerobic session inside the target range."
    }

    public func prompt(for snapshot: TrainingSnapshot, userGoal: String) -> String {
        let workouts = snapshot.recentWorkouts.map { workout in
            "- duration_minutes=\(Int(workout.duration / 60)), zone2_minutes=\(workout.zone2Minutes), compliance=\(String(format: "%.2f", workout.compliance)), average_hr=\(workout.averageHeartRate), note=\(workout.note ?? "none")"
        }.joined(separator: "\n")

        return """
        You are a cautious endurance coach for a consumer fitness app. Give supportive, practical Zone 2 coaching without medical claims.

        User goal:
        \(userGoal)

        Coach context:
        \(contextSummary(for: snapshot))

        Current training snapshot:
        - target_zone_bpm=\(snapshot.zone.lowerBound)-\(snapshot.zone.upperBound)
        - weekly_zone2_minutes=\(snapshot.weeklyZone2Minutes)
        - weekly_target_minutes=\(snapshot.weeklyTargetMinutes)
        - average_compliance=\(String(format: "%.2f", snapshot.averageCompliance))
        - resting_heart_rate=\(snapshot.restingHeartRate.map(String.init) ?? "unknown")
        - hrv_ms=\(snapshot.hrvMilliseconds.map { String(format: "%.1f", $0) } ?? "unknown")
        - vo2_max=\(snapshot.vo2Max.map { String(format: "%.1f", $0) } ?? "unknown")

        Recent workouts:
        \(workouts)

        Return:
        1. One concise headline.
        2. A short explanation of the pattern.
        3. The next workout recommendation.
        4. A recovery caution.
        """
    }
}
