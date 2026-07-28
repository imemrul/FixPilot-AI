export type NotificationChannel = "slack" | "email";

export function chooseChannels(severity: "critical" | "high" | "medium" | "low"): NotificationChannel[] {
  if (severity === "critical" || severity === "high") {
    return ["slack", "email"];
  }
  return ["slack"];
}

