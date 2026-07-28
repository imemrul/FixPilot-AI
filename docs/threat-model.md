# Threat Model

## Scope

The platform processes telemetry, incident metadata, deployment history, user sessions, approvals, and remediation requests across multiple tenants.

## Critical Assets

- Authentication credentials and refresh tokens
- Tenant membership and RBAC assignments
- Incident evidence and analysis artifacts
- Approval decisions and remediation execution history
- Service credentials and signing keys
- Audit records and outbox/inbox state

## Trust Boundaries

- Browser to API gateway
- Gateway to internal services
- Services to message broker
- Services to databases
- Services to AI provider boundary
- CI/CD to container registry and cluster

## Main Threats

| Threat | Scenario | Primary Controls |
|---|---|---|
| Account takeover | Credential stuffing or token replay | Argon2id, MFA, short-lived tokens, rotation, revocation, rate limits |
| Cross-tenant data exposure | Forged tenant ID in request body or cache collision | Verified claims, RLS, tenant-prefixed cache keys, policy tests |
| Event forgery | Malicious producer emits fake approval event | Service identities, signed ingress, broker ACLs, producer allowlists |
| Prompt injection | Logs or commits try to alter AI behavior | Sanitization, prompt boundary rules, structured validation, provider isolation |
| Unauthorized remediation | User attempts rollback without approval | Separation of duties, typed confirmation, policy engine, audit trail |
| Secret exfiltration | Logs or traces contain tokens | Redaction filters, denylisted fields, structured logging controls |
| Replay/duplication | Same event delivered multiple times | Inbox dedupe, idempotency keys, Redis locks, bounded retries |
| Supply-chain compromise | Malicious dependency or image | Pinned dependencies, SBOM, image scanning, signing, least-privilege CI |
| SSRF | User-supplied webhook or integration URL | Allowlists, URL validation, metadata endpoint blocking |
| Audit tampering | History modified after execution | Hash chaining, append-only semantics, restricted writers |

## Security Objectives

- Confidentiality of tenant data and credentials
- Integrity of incidents, approvals, and execution history
- Availability of detection and notification pipeline
- Non-repudiation for sensitive remediation approvals

## Residual Risks

- LLM hallucination cannot be eliminated; only bounded and disclosed
- Telemetry quality may still reduce confidence
- Operational drift between environments must be controlled by CI/CD and policy

