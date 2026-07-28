# Identity Domain

Phase 1 defines the Laravel ownership boundary for:

- tenants
- users
- memberships
- roles
- permissions
- sessions
- mfa_factors
- refresh_tokens
- audit_events

Key rules:

- tenant context is derived from verified claims
- refresh tokens rotate and are hashed at rest
- high-risk approvals require separation of duties

