# Security Architecture

## Authentication Flow

1. User signs in through `web-dashboard` to `api-gateway`.
2. `api-gateway` forwards auth requests to `identity-service`.
3. `identity-service` verifies credentials with Argon2id and optional TOTP.
4. Access token contains subject, tenant memberships, active tenant, roles, and session ID.
5. Refresh token is rotated, hashed at rest, and bound to a revocable session record.
6. Browser session uses secure, HttpOnly, SameSite cookies via BFF pattern.

## Authorization Boundaries

- `api-gateway` performs coarse route authentication and correlation ID propagation.
- Downstream services authorize against signed claims and local policy checks.
- Critical remediation approval enforces separation of duties and optional two-person rule.

## AI Safety Controls

- Evidence is sanitized and redacted before prompt assembly.
- Prompt templates are versioned and isolated from operational data.
- LLM response is accepted only if it matches the strict response schema.
- Provider latency, retries, and cost are capped.

## Audit Integrity

- Sensitive actions emit append-only audit entries.
- Entries include actor, tenant, target, event hash, previous hash, and trace ID.
- Hash chaining makes tampering evident.

