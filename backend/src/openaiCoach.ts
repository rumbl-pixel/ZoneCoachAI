import OpenAI from "openai";
import { CoachRecommendationSchema, type CoachRecommendation, type CoachRecommendationRequest } from "./schemas.js";
import { buildCoachPrompt } from "./coachPrompt.js";

export interface CoachClient {
  recommend(input: CoachRecommendationRequest): Promise<CoachRecommendation>;
}

export class MissingOpenAIKeyError extends Error {
  constructor() {
    super("OPENAI_API_KEY is not configured on the backend");
    this.name = "MissingOpenAIKeyError";
  }
}

export class OpenAICoachClient implements CoachClient {
  private readonly client: OpenAI;
  private readonly model: string;

  constructor(options: { apiKey?: string; model: string }) {
    if (!options.apiKey) {
      throw new MissingOpenAIKeyError();
    }

    this.client = new OpenAI({ apiKey: options.apiKey });
    this.model = options.model;
  }

  async recommend(input: CoachRecommendationRequest): Promise<CoachRecommendation> {
    const response = await this.client.responses.create({
      model: this.model,
      input: [
        {
          role: "system",
          content: "You are ZoneCoachAI's coaching backend. Return only valid JSON."
        },
        {
          role: "user",
          content: buildCoachPrompt(input)
        }
      ],
      text: {
        format: {
          type: "json_schema",
          name: "coach_recommendation",
          schema: {
            type: "object",
            additionalProperties: false,
            required: ["headline", "summary", "nextWorkout", "recoveryNote"],
            properties: {
              headline: { type: "string" },
              summary: { type: "string" },
              nextWorkout: { type: "string" },
              recoveryNote: { type: "string" }
            }
          },
          strict: true
        }
      }
    });

    const rawText = response.output_text;
    return CoachRecommendationSchema.parse(JSON.parse(rawText));
  }
}
