# ADR 0001: Platform Foundation

- Status: Accepted
- Date: 2026-07-28

## Context

FixPilot AI must support a high-trust incident-response workflow where telemetry ingestion, incident correlation, AI analysis, approvals, remediation, and auditability remain independently deployable and resilient to partial failure.

## Decision

We will use a polyglot event-driven microservice architecture with the following service boundaries:

- `api-gateway`: public ingress, aggregation, BFF concerns, WebSocket/SSE fan-out, rate limits
- `identity-service`: authentication, MFA, sessions, memberships, RBAC, service identities
- `incident-service`: incidents, evidence metadata, deployments, timelines, audit orchestration
- `ingestion-service`: telemetry intake, anomaly detection, OpenSearch indexing, event emission
- `analyzer-service`: sanitization, evidence packing, AI invocation, structured validation
- `notification-service`: email and Slack delivery orchestration and delivery status events
- `remediation-service`: safe mock remediation proposals, approvals, policy enforcement, execution
- `web-dashboard`: operator-facing UI

## Rationale

- Polyglot services fit the mandated stack without forcing a false monolith.
- RabbitMQ decouples telemetry and workflow stages while enabling retries and DLQs.
- PostgreSQL remains the source of truth for transactional domains.
- Redis is reserved for ephemeral concerns such as locks, rate limits, token denylists, idempotency, and cache.
- OpenSearch is used only for operational search, never for approval or execution truth.
- OpenTelemetry is mandatory across all services to tie incidents, approvals, remediation, and AI activity together.

## Consequences

Positive:

- Independent scaling and deployment
- Strong audit and tenancy boundaries
- Clear ownership of failure handling and schema evolution

Negative:

- More operational complexity
- Need for rigorous event versioning and contract testing
- Local development requires multiple runtimes and containers

## Phase 1 Scope

Phase 1 prioritizes:

- Monorepo foundation
- Core architecture and security documents
- Shared event and API contracts
- Tenant-aware identity domain model
- Design tokens and dashboard specification
- Runnable verification assets that do not depend on unavailable local runtimes

