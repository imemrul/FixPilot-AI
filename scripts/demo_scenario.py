from __future__ import annotations

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))

from apps.analyzer_service_runner import run_mock_incident_demo


def main() -> int:
    for line in run_mock_incident_demo():
        print(line)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
