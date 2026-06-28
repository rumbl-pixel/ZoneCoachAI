import Fastify from "fastify";
import cors from "@fastify/cors";
import type { AppConfig } from "./config.js";
import { allowedOrigins } from "./config.js";
import { requireClientApiKey } from "./auth.js";
import { CoachRecommendationRequestSchema } from "./schemas.js";
import type { CoachClient } from "./openaiCoach.js";
import { MissingOpenAIKeyError } from "./openaiCoach.js";

export function buildApp(options: { config: AppConfig; coach: CoachClient }) {
  const app = Fastify({
    logger: true
  });

  const origins = allowedOrigins(options.config);
  app.register(cors, {
    origin: origins.length > 0 ? origins : false
  });

  app.get("/health", async () => {
    return {
      ok: true,
      service: "zonecoachai-backend"
    };
  });

  app.post(
    "/v1/coach/recommendation",
    {
      preHandler: requireClientApiKey(options.config.ZONECOACH_API_KEY)
    },
    async (request, reply) => {
      const parsed = CoachRecommendationRequestSchema.safeParse(request.body);
      if (!parsed.success) {
        return reply.code(400).send({
          error: "invalid_request",
          issues: parsed.error.issues
        });
      }

      try {
        return await options.coach.recommend(parsed.data);
      } catch (error) {
        if (error instanceof MissingOpenAIKeyError) {
          return reply.code(503).send({
            error: "server_not_configured",
            message: error.message
          });
        }

        request.log.error({ error }, "coach recommendation failed");
        return reply.code(502).send({
          error: "coach_failed",
          message: "Unable to generate coaching recommendation"
        });
      }
    }
  );

  return app;
}
