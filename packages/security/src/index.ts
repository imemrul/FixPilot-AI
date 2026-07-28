export function buildTenantCacheKey(tenantId: string, scope: string, key: string): string {
  return `tenant:${tenantId.toLowerCase()}:${scope.toLowerCase()}:${key.toLowerCase()}`;
}

export function assertTenantClaim(claimTenantId: string, requestedTenantId?: string): string {
  if (requestedTenantId && requestedTenantId !== claimTenantId) {
    throw new Error("tenant context mismatch");
  }
  return claimTenantId;
}

