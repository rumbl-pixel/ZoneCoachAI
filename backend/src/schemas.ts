import { z } from "zod";

export const WorkoutSummarySchema = z.object({
  id: z.string().uuid().optional(),
  startedAt: z.string().datetime(),
  duration: z.number().nonnegative(),
  averageHeartRate: z.number().int().nonnegative(),
  zone2Minutes: z.number().int().nonnegative(),
  compliance: z.number().min(0).max(1),
  note: z.string().max(1000).nullable().optional()
});

export const TrainingSnapshotSchema = z.object({
  zone: z.object({
    lowerBound: z.number().int().positive(),
    upperBound: z.number().int().positive()
  }).refine((zone) => zone.lowerBound <= zone.upperBound, {
    message: "zone.lowerBound must be less than or equal to zone.upperBound"
  }),
  weeklyZone2Minutes: z.number().int().nonnegative(),
  weeklyTargetMinutes: z.number().int().positive(),
  averageCompliance: z.number().min(0).max(1),
  restingHeartRate: z.number().int().positive().nullable().optional(),
  hrvMilliseconds: z.number().positive().nullable().optional(),
  vo2Max: z.number().positive().nullable().optional(),
  recentWorkouts: z.array(WorkoutSummarySchema).max(10)
});

export const CoachRecommendationRequestSchema = z.object({
  userGoal: z.string().trim().min(1).max(500),
  snapshot: TrainingSnapshotSchema
});

export const CoachRecommendationSchema = z.object({
  headline: z.string().min(1).max(120),
  summary: z.string().min(1).max(800),
  nextWorkout: z.string().min(1).max(800),
  recoveryNote: z.string().min(1).max(800)
});

export type CoachRecommendationRequest = z.infer<typeof CoachRecommendationRequestSchema>;
export type CoachRecommendation = z.infer<typeof CoachRecommendationSchema>;
