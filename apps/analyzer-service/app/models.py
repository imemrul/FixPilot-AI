from __future__ import annotations

from dataclasses import asdict, dataclass
import re
from typing import Any


@dataclass(slots=True)
class RootCauseHypothesis:
    title: str
    confidence: float
    evidence_refs: list[str]

    def __post_init__(self) -> None:
        if not 0 <= self.confidence <= 1:
            raise ValueError("confidence must be between 0 and 1")
        if not self.evidence_refs:
            raise ValueError("evidence_refs cannot be empty")


@dataclass(slots=True)
class AnalysisResponse:
    incident_summary: str
    affected_service: str
    affected_endpoints: list[str]
    likely_root_causes: list[RootCauseHypothesis]
    confidence_score: float
    supporting_evidence: list[str]
    contradictory_evidence: list[str]
    alternative_hypotheses: list[str]
    recommended_actions: list[str]
    rollback_recommendation: str
    verification_steps: list[str]
    safety_warnings: list[str]
    missing_information: list[str]

    def __post_init__(self) -> None:
        if len(self.incident_summary) < 20:
            raise ValueError("incident_summary must be at least 20 characters")
        if not 0 <= self.confidence_score <= 1:
            raise ValueError("confidence_score must be between 0 and 1")
        if not self.affected_service:
            raise ValueError("affected_service is required")


def sanitize_operational_text(raw: str) -> str:
    sanitized = raw.replace("\n", " ").strip()
    patterns = [
        (r"authorization:\s*bearer\s+\S+", "authorization: [redacted-token]"),
        (r"bearer\s+\S+", "bearer [redacted-token]"),
        (r"password=\S+", "password=[redacted-secret]"),
        (r"api_key=\S+", "api_key=[redacted-secret]"),
        (r"secret=\S+", "secret=[redacted-secret]"),
    ]
    for pattern, replacement in patterns:
        sanitized = re.sub(pattern, replacement, sanitized, flags=re.IGNORECASE)
    return sanitized[:4000]


def build_analysis_record(response: AnalysisResponse, prompt_version: str, model_id: str) -> dict[str, Any]:
    return {
        "prompt_version": prompt_version,
        "model_id": model_id,
        "response": {
            **asdict(response),
            "likely_root_causes": [asdict(item) for item in response.likely_root_causes],
        },
    }
