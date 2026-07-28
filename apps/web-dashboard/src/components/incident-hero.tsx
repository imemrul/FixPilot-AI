type IncidentHeroProps = {
  message: string;
  severity: "critical" | "high" | "medium" | "low";
};

export function IncidentHero({ message, severity }: IncidentHeroProps) {
  return { message, severity };
}

