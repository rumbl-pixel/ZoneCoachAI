import type { CoachRecommendationRequest } from "./schemas.js";

export function buildCoachPrompt(input: CoachRecommendationRequest): string {
  const { snapshot, userGoal } = input;
  const remaining = Math.max(0, snapshot.weeklyTargetMinutes - snapshot.weeklyZone2Minutes);
  const compliancePercent = Math.round(snapshot.averageCompliance * 100);
  const workouts = snapshot.recentWorkouts.map((workout) => {
    return [
      `duration_minutes=${Math.round(workout.duration / 60)}`,
      `zone2_minutes=${workout.zone2Minutes}`,
      `compliance=${workout.compliance.toFixed(2)}`,
      `average_hr=${workout.averageHeartRate}`,
      `note=${workout.note ?? "none"}`
    ].join(", ");
  });

  return `
You are a cautious endurance coach for a consumer fitness app.
Give practical Zone 2 coaching. Do not provide medical diagnosis, treatment, or medication advice.
If the data suggests fatigue or poor control, reduce intensity before increasing volume.

User goal:
${userGoal}

Coach context:
${remaining} Zone 2 minutes remain this week. Average control is ${compliancePercent}%.

Current training snapshot:
- target_zone_bpm=${snapshot.zone.lowerBound}-${snapshot.zone.upperBound}
- weekly_zone2_minutes=${snapshot.weeklyZone2Minutes}
- weekly_target_minutes=${snapshot.weeklyTargetMinutes}
- average_compliance=${snapshot.averageCompliance.toFixed(2)}
- resting_heart_rate=${snapshot.restingHeartRate ?? "unknown"}
- hrv_ms=${snapshot.hrvMilliseconds ?? "unknown"}
- vo2_max=${snapshot.vo2Max ?? "unknown"}

Recent workouts:
${workouts.length > 0 ? workouts.map((workout) => `- ${workout}`).join("\n") : "- none"}

Return strict JSON with exactly these fields:
headline, summary, nextWorkout, recoveryNote
`.trim();
}
