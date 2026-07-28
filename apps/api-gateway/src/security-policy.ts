export const securityPolicy = {
  cors: {
    allowedOrigins: ["https://fixpilot-ai.test"],
    allowCredentials: true
  },
  headers: {
    "content-security-policy": "default-src 'self'; connect-src 'self' https://fixpilot-ai.test https://api.fixpilot-ai.test;",
    "strict-transport-security": "max-age=31536000; includeSubDomains; preload",
    "x-content-type-options": "nosniff",
    "referrer-policy": "strict-origin-when-cross-origin",
    "permissions-policy": "camera=(), microphone=(), geolocation=()"
  }
} as const;
