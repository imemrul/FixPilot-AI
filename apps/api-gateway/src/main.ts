type GatewayRoute = {
  method: "GET" | "POST";
  path: string;
  upstream: string;
  authRequired: boolean;
};

export const gatewayRoutes: GatewayRoute[] = [
  { method: "POST", path: "/api/v1/auth/login", upstream: "identity-service", authRequired: false },
  { method: "GET", path: "/api/v1/incidents", upstream: "incident-service", authRequired: true },
  { method: "POST", path: "/api/v1/incidents/:incidentId/analysis", upstream: "incident-service", authRequired: true },
  { method: "POST", path: "/api/v1/remediations/:remediationId/approvals", upstream: "remediation-service", authRequired: true }
];

