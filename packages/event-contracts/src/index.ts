export type EventEnvelope<TPayload> = {
  event_id: string;
  event_type: string;
  event_version: number;
  tenant_id: string;
  correlation_id: string;
  causation_id: string;
  trace_id: string;
  producer: string;
  occurred_at: string;
  payload: TPayload;
  metadata: Record<string, unknown>;
};

export type TelemetryAnomalyDetectedPayload = {
  service: string;
  environment: string;
  anomaly_type: string;
  metric_name: string;
  baseline_value: number;
  current_value: number;
  observed_window_minutes: number;
};

