import { buildApp } from "./app.js";
import { loadConfig } from "./config.js";
import { OpenAICoachClient } from "./openaiCoach.js";

const config = loadConfig();
const app = buildApp({
  config,
  coach: new OpenAICoachClient({
    apiKey: config.OPENAI_API_KEY,
    model: config.OPENAI_MODEL
  })
});

await app.listen({
  port: config.PORT,
  host: "0.0.0.0"
});
