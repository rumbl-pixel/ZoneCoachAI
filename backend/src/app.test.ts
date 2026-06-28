import { describe, expect, it } from "vitest";
import { buildApp } from "./app.js";
import type { AppConfig } from "./config.js";
import type { CoachClient } from "./openaiCoach.js";
import type { CoachRecommendationRequest } from "./schemas.js";

const config: AppConfig = {
  OPENAI_API_KEY: "test-openai-key",
  OPENAI_MODEL: "test-model",
  ZONECOACH_API_KEY: "test-client-key-123456",
  PORT: 8787,
  ALLOWED_ORIGINS: ""
};

const payload: CoachRecommendationRequest = {
  userGoal: "Improve endurance for hiking",
  snapshot: {
    zone: { lowerBound: 128, upperBound: 145 },
    weeklyZone2Minutes: 80,
    weeklyTargetMinutes: 150,
    averageCompliance: 0.82,
    restingHeartRate: 54,
    hrvMilliseconds: 62,
    vo2Max: 47.2,
    recentWorkouts: [
      {
        startedAt: new Date("2026-06-28T01:00:00.000Z").toISOString(),
        duration: 2400,
        averageHeartRate: 136,
        zone2Minutes: 32,
        compliance: 0.8,
        note: "Felt steady"
      }
    ]
  }
};

describe("coach recommendation API", () => {
  it("returns a recommendation when authorized", async () => {
    const coach: CoachClient = {
      async recommend() {
        return {
          headline: "Hold the aerobic line",
          summary: "Your control is solid and you have room for one steady session.",
          nextWorkout: "Run or ride 35 minutes at 128-145 bpm.",
          recoveryNote: "Keep it conversational and stop if symptoms feel unusual."
        };
      }
    };

    const app = buildApp({ config, coach });
    const response = await app.inject({
      method: "POST",
      url: "/v1/coach/recommendation",
      headers: {
        authorization: "Bearer test-client-key-123456"
      },
      payload
    });

    expect(response.statusCode).toBe(200);
    expect(response.json()).toMatchObject({
      headline: "Hold the aerobic line"
    });
  });

  it("rejects missing client API key", async () => {
    const app = buildApp({
      config,
      coach: {
        async recommend() {
          throw new Error("should not be called");
        }
      }
    });

    const response = await app.inject({
      method: "POST",
      url: "/v1/coach/recommendation",
      payload
    });

    expect(response.statusCode).toBe(401);
    expect(response.json()).toMatchObject({
      error: "unauthorized"
    });
  });

  it("validates training snapshots", async () => {
    const app = buildApp({
      config,
      coach: {
        async recommend() {
          throw new Error("should not be called");
        }
      }
    });

    const response = await app.inject({
      method: "POST",
      url: "/v1/coach/recommendation",
      headers: {
        authorization: "Bearer test-client-key-123456"
      },
      payload: {
        ...payload,
        snapshot: {
          ...payload.snapshot,
          averageCompliance: 3
        }
      }
    });

    expect(response.statusCode).toBe(400);
    expect(response.json()).toMatchObject({
      error: "invalid_request"
    });
  });
});
