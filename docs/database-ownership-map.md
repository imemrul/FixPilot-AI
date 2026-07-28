# Database Ownership Map

| Service | Database | Owned Tables |
|---|---|---|
| identity-service | PostgreSQL `fixpilot_identity` | tenants, users, memberships, roles, permissions, sessions, mfa_factors, refresh_tokens, audit_events |
| incident-service | PostgreSQL `fixpilot_incident` | incidents, incident_services, evidence, deployments, incident_timeline, post_incident_reports, outbox, inbox |
| analyzer-service | PostgreSQL `fixpilot_analysis` | analyses, analysis_evidence_refs, prompt_runs, outbox, inbox |
| notification-service | PostgreSQL `fixpilot_notification` | notification_channels, notification_messages, delivery_attempts, outbox, inbox |
| remediation-service | PostgreSQL `fixpilot_remediation` | remediation_plans, approvals, remediation_executions, policy_evaluations, execution_locks, outbox, inbox |
| ingestion-service | PostgreSQL `fixpilot_ingestion` | anomaly_rules, intake_checkpoints, outbox, inbox |

## Notes

- OpenSearch stores denormalized telemetry and search projections only.
- Redis stores locks, rate limits, token denylists, cache, and idempotency markers only.
- RLS applies to all tenant-owned PostgreSQL tables.

