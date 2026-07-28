# Event Catalog

## Envelope

Every event uses this versioned envelope:

- `event_id`
- `event_type`
- `event_version`
- `tenant_id`
- `correlation_id`
- `causation_id`
- `trace_id`
- `producer`
- `occurred_at`
- `payload`
- `metadata`

## Domain Events

| Event | Producer | Consumers | Purpose |
|---|---|---|---|
| `telemetry.anomaly.detected.v1` | ingestion-service | incident-service | Start incident workflow |
| `incident.created.v1` | incident-service | notification-service, api-gateway | Broadcast incident creation |
| `evidence.collection.requested.v1` | incident-service | ingestion-service | Collect logs, traces, metrics, deployment refs |
| `evidence.collected.v1` | ingestion-service | incident-service, analyzer-service | Confirm evidence package ready |
| `analysis.requested.v1` | incident-service | analyzer-service | Trigger AI analysis |
| `analysis.completed.v1` | analyzer-service | incident-service, remediation-service | Provide structured hypothesis |
| `remediation.proposed.v1` | remediation-service | incident-service, notification-service | Request human approval |
| `remediation.approved.v1` | remediation-service | incident-service | Record approval outcome |
| `remediation.rejected.v1` | remediation-service | incident-service | Record rejection outcome |
| `remediation.executed.v1` | remediation-service | incident-service, notification-service | Record execution |
| `remediation.failed.v1` | remediation-service | incident-service, notification-service | Record failure |
| `incident.resolved.v1` | incident-service | notification-service, api-gateway | Close workflow |

## Reliability Rules

- Retries use exponential backoff with jitter.
- Max delivery attempts are bounded per queue.
- Poison messages route to DLQ after exhaustion.
- Consumers must persist inbox dedupe by `event_id`.
- Outbox rows carry publish status and retry schedule.

