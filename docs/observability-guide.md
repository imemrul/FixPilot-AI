# Observability Guide

Every service emits:

- OpenTelemetry traces
- Structured JSON logs
- Prometheus metrics
- Correlation IDs and tenant IDs

## Core metrics

- `fixpilot_http_request_duration_seconds`
- `fixpilot_queue_publish_total`
- `fixpilot_queue_consume_total`
- `fixpilot_queue_dlq_total`
- `fixpilot_incident_pipeline_latency_seconds`
- `fixpilot_ai_analysis_duration_seconds`
- `fixpilot_ai_analysis_failures_total`

