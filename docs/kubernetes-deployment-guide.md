# Kubernetes Deployment Guide

## Namespaces

- `fixpilot-platform`
- `fixpilot-observability`

## Deployment order

1. Secrets and config
2. PostgreSQL, Redis, RabbitMQ, OpenSearch
3. Identity, incident, ingestion, analyzer
4. Notification, remediation, API gateway
5. Web dashboard
6. Prometheus, Grafana, tracing backend

## Controls

- NetworkPolicies default deny
- Non-root security contexts
- Readiness and startup probes
- HPAs on queue-backed and HTTP services

