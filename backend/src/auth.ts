import type { FastifyReply, FastifyRequest } from "fastify";

export function requireClientApiKey(expectedKey: string | undefined) {
  return async function authenticate(request: FastifyRequest, reply: FastifyReply) {
    if (!expectedKey) {
      return reply.code(503).send({
        error: "server_not_configured",
        message: "ZONECOACH_API_KEY is not configured on the backend"
      });
    }

    const authorization = request.headers.authorization;
    const token = authorization?.startsWith("Bearer ") ? authorization.slice("Bearer ".length) : undefined;

    if (token !== expectedKey) {
      return reply.code(401).send({
        error: "unauthorized",
        message: "Missing or invalid bearer token"
      });
    }
  };
}
