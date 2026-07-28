export type TelemetryPoint = {
  service: string;
  metricName: string;
  baselineValue: number;
  currentValue: number;
  environment: string;
  observedWindowMinutes: number;
};

export function detectErrorRateAnomaly(point: TelemetryPoint): boolean {
  if (point.metricName !== "error_rate") {
    return false;
  }
  return point.currentValue >= point.baselineValue * 3 && point.currentValue >= 0.05;
}

