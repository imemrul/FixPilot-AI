# Service Responsibility Matrix

| Service | Primary Ownership | REST APIs | Events Produced | Events Consumed | Data Store |
|---|---|---|---|---|---|
| api-gateway | Public ingress, BFF, streaming updates | `/api/v1/*` proxy and aggregation | `gateway.request.failed.v1` | most domain events for client fan-out | none durable |
| identity-service | Auth, sessions, MFA, RBAC, memberships | `/api/v1/auth`, `/api/v1/users`, `/api/v1/roles` | `identity.user.created.v1`, `identity.session.revoked.v1` | `tenant.created.v1` | PostgreSQL `identity` |
| incident-service | Incidents, timelines, evidence refs, deployments | `/api/v1/incidents`, `/api/v1/deployments` | `incident.created.v1`, `evidence.collection.requested.v1`, `incident.resolved.v1` | anomaly, analysis, remediation, notification events | PostgreSQL `incident` |
| ingestion-service | Telemetry intake, anomaly detection, OpenSearch indexing | `/api/v1/telemetry`, `/api/v1/health` | `telemetry.anomaly.detected.v1`, `evidence.collected.v1` | none required in Phase 1 | OpenSearch plus PostgreSQL inbox/outbox |
| analyzer-service | Sanitization, AI invocation, output validation | `/api/v1/analysis` | `analysis.completed.v1` | `analysis.requested.v1` | PostgreSQL `analysis` |
| notification-service | Slack/email dispatch and delivery tracking | `/api/v1/channels`, `/api/v1/notifications` | `notification.sent.v1`, `notification.failed.v1` | incident, approval, remediation events | PostgreSQL `notification` |
| remediation-service | Proposals, approvals, policy, mock execution | `/api/v1/remediations`, `/api/v1/approvals` | `remediation.proposed.v1`, `remediation.approved.v1`, `remediation.executed.v1`, `remediation.failed.v1` | analysis, approval commands | PostgreSQL `remediation` |
| web-dashboard | Operator UI | none server-trust; uses gateway | none | receives SSE/WebSocket updates | browser state only |

## Ownership Rules

- No service may read or write another service's database.
- Shared understanding moves through versioned contracts, not shared tables.
- Cross-service joins are performed in APIs or by consuming events into local projections.

