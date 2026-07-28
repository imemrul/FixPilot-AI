export type RequestContext = {
  correlationId: string;
  traceId: string;
  tenantId?: string;
};

export function withCorrelationHeaders(context: RequestContext): Record<string, string> {
  return {
    "x-correlation-id": context.correlationId,
    "x-trace-id": context.traceId
  };
}

