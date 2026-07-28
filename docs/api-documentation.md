# API Documentation

Primary public API surface is exposed through the API gateway under `/api/v1`.

## Baseline conventions

- Correlation ID required on every request, generated if absent
- JSON error envelope:
  - `code`
  - `message`
  - `correlation_id`
  - `details`
- Cursor pagination for large collections
- Filtering and sorting on list endpoints
- Idempotency keys on state-changing endpoints that may be retried

## Initial endpoints

- `POST /api/v1/auth/login`
- `POST /api/v1/auth/refresh`
- `POST /api/v1/auth/logout`
- `GET /api/v1/incidents`
- `GET /api/v1/incidents/:incidentId`
- `POST /api/v1/incidents/:incidentId/analysis`
- `POST /api/v1/remediations/:remediationId/approvals`

