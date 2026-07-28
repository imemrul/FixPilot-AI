from __future__ import annotations

from dataclasses import asdict
import importlib.util
from pathlib import Path
import sys

try:
    from .models import AnalysisResponse, RootCauseHypothesis, build_analysis_record, sanitize_operational_text
except ImportError:
    models_path = Path(__file__).with_name("models.py")
    spec = importlib.util.spec_from_file_location("fixpilot_analyzer_models", models_path)
    module = importlib.util.module_from_spec(spec)
    assert spec is not None and spec.loader is not None
    sys.modules["fixpilot_analyzer_models"] = module
    spec.loader.exec_module(module)
    AnalysisResponse = module.AnalysisResponse
    RootCauseHypothesis = module.RootCauseHypothesis
    build_analysis_record = module.build_analysis_record
    sanitize_operational_text = module.sanitize_operational_text


def mock_analysis() -> dict[str, object]:
    response = AnalysisResponse(
        incident_summary="Payment API errors increased from 1.0% to 18.2% shortly after deployment v2.4.1.",
        affected_service="payment-api",
        affected_endpoints=["POST /payments"],
        likely_root_causes=[
            RootCauseHypothesis(
                title="Application behavior changed after deployment v2.4.1",
                confidence=0.87,
                evidence_refs=["deployment:v2.4.1", "metric:error_rate", "log:payment:500"],
            )
        ],
        confidence_score=0.87,
        supporting_evidence=["error rate spike started within six minutes of deployment"],
        contradictory_evidence=["no sustained database CPU spike observed"],
        alternative_hypotheses=["third-party provider latency regression"],
        recommended_actions=["run dry-run rollback eligibility check for payment-api"],
        rollback_recommendation="Recommend human-approved dry-run rollback to the last healthy version.",
        verification_steps=["compare error rate for 15 minutes before and after action"],
        safety_warnings=["AI output is a hypothesis and must be reviewed by an authorized responder."],
        missing_information=["feature flag mutation history"],
    )
    return build_analysis_record(response, prompt_version="phase1.mock.v1", model_id="mock-provider")


if __name__ == "__main__":
    sample = sanitize_operational_text("Authorization: Bearer abc payment failed password=secret")
    print({"sanitized": sample, "analysis": asdict(response) if False else mock_analysis()})
