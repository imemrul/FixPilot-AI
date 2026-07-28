from __future__ import annotations

import json
from pathlib import Path


REQUIRED_FILES = [
    "README.md",
    "docs/roadmap.md",
    "docs/rbac-matrix.md",
    "contracts/events/remediation-proposed.payload.schema.json",
    "apps/api-gateway/src/main.ts",
    "apps/analyzer-service/app/main.py",
    "scripts/demo_data.py",
]


def main() -> int:
    root = Path(__file__).resolve().parents[1]
    missing = [item for item in REQUIRED_FILES if not (root / item).exists()]
    if missing:
        for item in missing:
            print(f"missing: {item}")
        return 1

    demo_data = root / "tests" / "demo-data.json"
    if demo_data.exists():
        parsed = json.loads(demo_data.read_text(encoding="utf-8"))
        if "tenant" not in parsed or "deployment" not in parsed:
            print("invalid demo data shape")
            return 1

    print("repository verification passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

