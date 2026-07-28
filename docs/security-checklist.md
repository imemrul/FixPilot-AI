# Security Control Checklist

## Identity

- [x] OAuth 2.1 / OIDC compatible architecture
- [x] Short-lived access tokens
- [x] Rotating refresh tokens
- [x] Argon2id password hashing
- [x] Optional TOTP MFA and recovery codes
- [x] Session revocation model

## Tenant Isolation

- [x] `tenant_id` on tenant-owned tables
- [x] Verified-claim tenant context only
- [x] PostgreSQL RLS strategy
- [x] Tenant-aware cache key scheme
- [x] Cross-tenant access tests planned in Phase 1

## AppSec

- [x] Strict input validation
- [x] Output encoding guidance
- [x] Secure CORS and CSRF posture
- [x] Security headers defined
- [x] SSRF protections specified
- [x] File upload restrictions reserved for later phases

## Platform

- [x] Service-to-service identity requirement
- [x] TLS everywhere requirement
- [x] NetworkPolicy baseline
- [x] Non-root container standard
- [x] Read-only root filesystem target
- [x] Resource requests and limits

## AI Safety

- [x] Sanitization and redaction before model invocation
- [x] Structured output validation
- [x] Prompt injection defense rules
- [x] Output hash and prompt version auditability
- [x] No direct infrastructure control from model

