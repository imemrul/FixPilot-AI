from __future__ import annotations

import importlib.util
import sys
from pathlib import Path


def _load_analyzer_main():
    root = Path(__file__).resolve().parent
    path = root / "analyzer-service" / "app" / "main.py"
    spec = importlib.util.spec_from_file_location("fixpilot_analyzer_main", path)
    module = importlib.util.module_from_spec(spec)
    assert spec is not None and spec.loader is not None
    sys.modules["fixpilot_analyzer_main"] = module
    spec.loader.exec_module(module)
    return module


def run_mock_incident_demo() -> list[str]:
    analyzer = _load_analyzer_main()
    analysis = analyzer.mock_analysis()
    return [
        "1. Telemetry received",
        "2. Anomaly detected for payment-api error rate",
        "3. Incident created",
        "4. Evidence collected",
        f"5. Analysis completed with prompt {analysis['prompt_version']}",
        "6. Remediation proposed: dry-run rollback",
        "7. Awaiting human approval",
    ]

