# FixPilot AI

FixPilot AI is an event-driven production incident response platform that correlates telemetry and deployments, generates evidence-based AI root-cause hypotheses, and coordinates safe, human-approved remediation.

## What is in the Repository

This repository starts with a production-oriented monorepo foundation for a polyglot, event-driven platform built around NestJS, Laravel, FastAPI, RabbitMQ, Redis, PostgreSQL, OpenSearch, OpenTelemetry, Docker, Kubernetes, and AWS deployment patterns.

Current repository deliverables:

- Architecture decision records and threat model
- Versioned event and API contracts
- Tenant-aware identity domain model and security controls
- Shared design tokens and dashboard interaction specification
- Local infrastructure definitions for RabbitMQ, Redis, PostgreSQL, OpenSearch, Prometheus, Grafana, and Jaeger
- A runnable Python verification slice for event envelopes, tenant isolation rules, audit hashing, and AI structured-output validation
- Concrete starter implementations for the gateway, analyzer, ingestion, notification, remediation, and dashboard layers
- Demo-data generation and a mock incident lifecycle walkthrough

## Repository Structure

```text
FixPilot-AI/
├── apps/
├── contracts/
├── infrastructure/
├── packages/
├── scripts/
├── docs/
├── tests/
├── .github/workflows/
├── docker-compose.yml
├── Makefile
└── README.md
```

## Architecture

```mermaid
flowchart LR
    W[Web Dashboard\nNext.js] --> G[API Gateway\nNestJS]
    G --> I[Identity Service\nLaravel API]
    G --> C[Incident Service\nLaravel API]
    G --> R[Remediation Service\nNode.js]
    T[Telemetry Sources] --> N[Ingestion Service\nNode.js]
    N --> MQ[(RabbitMQ)]
    C --> MQ
    R --> MQ
    MQ --> A[Analyzer Service\nFastAPI]
    MQ --> O[Notification Service\nNode.js]
    MQ --> C
    I --> PGI[(PostgreSQL\nidentity)]
    C --> PGC[(PostgreSQL\nincident)]
    R --> PGR[(PostgreSQL\nremediation)]
    N --> OS[(OpenSearch)]
    A --> REDIS[(Redis)]
    OTEL[OpenTelemetry] --> J[Jaeger/Tempo]
    OTEL --> PROM[Prometheus]
    PROM --> GRAF[Grafana]
```

## Incident Lifecycle

```mermaid
flowchart LR
    A[Telemetry received] --> B[Anomaly detected]
    B --> C[Incident created]
    C --> D[Evidence collection requested]
    D --> E[Evidence collected]
    E --> F[AI analysis requested]
    F --> G[AI analysis completed]
    G --> H[Remediation proposed]
    H --> I[Notification sent]
    I --> J[Human approval requested]
    J --> K{Approved?}
    K -->|Yes| L[Remediation executed]
    K -->|No| M[Remediation rejected]
    L --> N[Verification completed]
    N --> O[Incident resolved]
    O --> P[Post-incident report generated]
```

## Core Principles

- Human approval is mandatory for production-changing actions.
- Each service owns its own data store.
- Event publication uses a transactional outbox where consistency matters.
- Consumers are idempotent and traceable.
- AI output is structured, validated, redacted, and never treated as fact without evidence.
- Tenant context always comes from verified authentication claims.

## Phase 1 Verification

Python-based verification is included because this workspace currently does not have Node.js, PHP, Composer, or Docker installed.

```bash
make verify
```

That command validates:

- Event envelope structure
- AI analysis structured output schema
- Tenant-aware cache key generation
- Audit-chain tamper evidence

## Local Commands Once Toolchains Are Installed

```bash
make bootstrap
make contracts
make verify
docker compose up -d
```

Use `fixpilot-ai.test` for the local dashboard hostname and `api.fixpilot-ai.test` for the local API hostname after adding the required hosts-file entries from [docs/local-setup.md](/home/imemrul/projects/FixPilot-AI/docs/local-setup.md).

## Documentation

- [Architecture Decision Record](docs/adr/0001-platform-foundation.md)
- [Threat Model](docs/threat-model.md)
- [Security Architecture](docs/security-architecture.md)
- [Service Responsibility Matrix](docs/service-responsibility-matrix.md)
- [Event Catalog](docs/event-catalog.md)
- [Design System](docs/design-system.md)
- [RBAC Matrix](docs/rbac-matrix.md)
- [Demo Scenario](docs/demo-scenario.md)
- [Dashboard Runner](docs/dashboard-runner.md)
- [How To Run](docs/how-to-run.md)
- [Phase Plan](docs/phase-plan.md)
