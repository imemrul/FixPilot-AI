from __future__ import annotations

import importlib.util
import sys
import unittest
from pathlib import Path

from packages.security.src.audit import AuditEntry
from packages.security.src.tenancy import assert_verified_tenant, tenant_cache_key


ROOT = Path(__file__).resolve().parents[2]


def load_module(name: str, relative_path: str):
    path = ROOT / relative_path
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    assert spec is not None and spec.loader is not None
    sys.modules[name] = module
    spec.loader.exec_module(module)
    return module


contracts_module = load_module("event_contracts", "packages/event-contracts/src/contracts.py")
analyzer_module = load_module("analyzer_models", "apps/analyzer-service/app/models.py")
EventEnvelope = contracts_module.EventEnvelope
AnalysisResponse = analyzer_module.AnalysisResponse
sanitize_operational_text = analyzer_module.sanitize_operational_text


class ContractsTestCase(unittest.TestCase):
    def test_event_envelope_dict_shape(self) -> None:
        envelope = EventEnvelope(
            event_type="incident.created.v1",
            tenant_id="tenant-acme",
            producer="incident-service",
            payload={"incident_id": "inc_123"},
            correlation_id="corr_1234567890",
            causation_id="cause_1234567890",
            trace_id="0123456789abcdef0123456789abcdef",
        )
        as_dict = envelope.as_dict()
        self.assertEqual(as_dict["event_type"], "incident.created.v1")
        self.assertEqual(as_dict["tenant_id"], "tenant-acme")

    def test_tenant_cache_key_is_namespaced(self) -> None:
        self.assertEqual(tenant_cache_key("Tenant-A", "session", "abc"), "tenant:tenant-a:session:abc")

    def test_tenant_mismatch_is_rejected(self) -> None:
        with self.assertRaises(PermissionError):
            assert_verified_tenant("tenant-a", "tenant-b")

    def test_audit_chain_changes_when_payload_changes(self) -> None:
        first = AuditEntry(
            actor_id="user_1",
            tenant_id="tenant-a",
            action="approval.created",
            target="remediation_1",
            trace_id="trace-1",
            payload={"approved": False},
            previous_hash="root",
        )
        second = AuditEntry(
            actor_id="user_1",
            tenant_id="tenant-a",
            action="approval.created",
            target="remediation_1",
            trace_id="trace-1",
            payload={"approved": True},
            previous_hash="root",
        )
        self.assertNotEqual(first.digest(), second.digest())

    def test_analysis_response_validation_and_sanitization(self) -> None:
        sanitized = sanitize_operational_text("Authorization: Bearer token-value payment failed password=hunter2")
        self.assertNotIn("token-value", sanitized)
        response = AnalysisResponse(
            incident_summary="Payment API errors increased sharply after deployment version v2.4.1.",
            affected_service="payment-api",
            affected_endpoints=["POST /payments"],
            likely_root_causes=[
                analyzer_module.RootCauseHypothesis(
                    title="Deployment introduced incompatible schema assumption",
                    confidence=0.84,
                    evidence_refs=["log:1", "trace:1"],
                )
            ],
            confidence_score=0.84,
            supporting_evidence=["errors began within six minutes of deployment"],
            contradictory_evidence=["no database saturation observed"],
            alternative_hypotheses=["downstream fraud provider latency"],
            recommended_actions=["run dry-run rollback assessment"],
            rollback_recommendation="Recommend human-reviewed rollback to v2.4.0 in dry-run mode first.",
            verification_steps=["monitor payment success rate for 15 minutes"],
            safety_warnings=["Do not execute without approver confirmation."],
            missing_information=["feature-flag change log"],
        )
        self.assertEqual(response.affected_service, "payment-api")
