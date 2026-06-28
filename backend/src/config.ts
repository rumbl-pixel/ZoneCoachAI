import dotenv from "dotenv";
import { z } from "zod";

dotenv.config({ path: "backend/.env.local" });
dotenv.config();

const ConfigSchema = z.object({
  OPENAI_API_KEY: z.string().min(1).optional(),
  OPENAI_MODEL: z.string().min(1).default("gpt-5.1-mini"),
  ZONECOACH_API_KEY: z.string().min(16).optional(),
  PORT: z.coerce.number().int().min(1).max(65535).default(8787),
  ALLOWED_ORIGINS: z.string().default("")
});

export type AppConfig = z.infer<typeof ConfigSchema>;

export function loadConfig(env: NodeJS.ProcessEnv = process.env): AppConfig {
  return ConfigSchema.parse(env);
}

export function allowedOrigins(config: AppConfig): string[] {
  return config.ALLOWED_ORIGINS
    .split(",")
    .map((origin) => origin.trim())
    .filter(Boolean);
}
