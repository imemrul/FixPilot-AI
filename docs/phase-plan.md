# Phase-by-Phase Delivery Plan

## Phase 1

Decision: establish contracts, tenancy and auth boundaries, security posture, design system, and local infrastructure first so later services can evolve without reworking core governance.

Files:

- `docs/*`
- `contracts/*`
- `packages/*`
- `apps/identity-service/*`
- `apps/analyzer-service/*`
- `apps/web-dashboard/*`
- `docker-compose.yml`
- `Makefile`

Verification:

- Python contract and safety tests

## Phase 2

Decision: build incident lifecycle backbone with incident-service, ingestion-service, outbox/inbox, retries, DLQ policies, and dashboard streaming.

## Phase 3

Decision: add evidence collection and AI analysis pipeline only after events and audit primitives are stable.

## Phase 4

Decision: implement approval workflow and safe remediation adapters after identity and incident ownership are reliable.

## Phase 5

Decision: harden observability, CI/CD, Kubernetes deployment, Helm packaging, and security automation after the vertical slice exists.

