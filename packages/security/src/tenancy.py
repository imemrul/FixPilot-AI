from __future__ import annotations


def tenant_cache_key(tenant_id: str, namespace: str, key: str) -> str:
    safe_tenant = tenant_id.strip().lower()
    safe_namespace = namespace.strip().lower()
    safe_key = key.strip().lower()
    return f"tenant:{safe_tenant}:{safe_namespace}:{safe_key}"


def assert_verified_tenant(claim_tenant_id: str, requested_tenant_id: str | None) -> str:
    if requested_tenant_id is not None and requested_tenant_id != claim_tenant_id:
        raise PermissionError("tenant context mismatch")
    return claim_tenant_id

